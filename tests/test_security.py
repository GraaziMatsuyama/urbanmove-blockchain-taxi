
import sys
from pathlib import Path
from web3.exceptions import ContractLogicError, Web3RPCError

sys.path.insert(
    0, str(Path(__file__).resolve().parents[1] / "scripts")
)

from blockchain_connection import web3, contract

passenger = web3.eth.accounts[2]
unauthorised = web3.eth.accounts[3]
fare = web3.to_wei(1, "ether")

def execute(function, sender, value=0):
    tx = function.transact({
        "from": sender,
        "value": value
    })
    receipt = web3.eth.wait_for_transaction_receipt(tx)

    if receipt.status != 1:
        raise RuntimeError("Transaction failed")

def expect_rejection(function, sender, message, value=0):
    try:
        function.call({"from": sender, "value": value})
    except (ContractLogicError, Web3RPCError) as error:
        if "revert" not in str(error).lower():
            raise
        print("[PASS]", message)
        return

    raise AssertionError(message + " - NOT REJECTED")

print("\n=== UrbanMove Security Tests ===")

initial_balance = contract.functions.getContractBalance().call()

# Create booking
execute(contract.functions.createBooking(fare), passenger)
booking_id = contract.functions.bookingCount().call()

# Reject unauthorised payment
expect_rejection(
    contract.functions.payFare(booking_id),
    unauthorised,
    "Unauthorised payment rejected",
    fare
)

# Pay correct fare
execute(contract.functions.payFare(booking_id), passenger, fare)

# Reject duplicate payment
expect_rejection(
    contract.functions.payFare(booking_id),
    passenger,
    "Duplicate payment rejected",
    fare
)

# Reject unverified driver
assert not contract.functions.verifiedDrivers(unauthorised).call()

expect_rejection(
    contract.functions.acceptBooking(booking_id),
    unauthorised,
    "Unverified driver rejected"
)

# Reject premature payment release
expect_rejection(
    contract.functions.releasePayment(booking_id),
    passenger,
    "Premature payment release rejected"
)

# Reject unauthorised cancellation
expect_rejection(
    contract.functions.cancelBooking(booking_id),
    unauthorised,
    "Unauthorised cancellation rejected"
)

# Cancel booking and refund passenger
execute(contract.functions.cancelBooking(booking_id), passenger)

assert contract.functions.bookings(booking_id).call()[4] == 3
print("[PASS] Booking cancelled")

assert not contract.functions.farePaid(booking_id).call()
assert contract.functions.getContractBalance().call() == initial_balance
print("[PASS] Escrow cleared after cancellation")

# Reject payment after cancellation
expect_rejection(
    contract.functions.payFare(booking_id),
    passenger,
    "Payment after cancellation rejected",
    fare
)

print("\nALL SECURITY TESTS PASSED")
