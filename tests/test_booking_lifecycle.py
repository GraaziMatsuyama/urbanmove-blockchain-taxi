
import sys
from pathlib import Path

sys.path.insert(
    0, str(Path(__file__).resolve().parents[1] / "scripts")
)

from blockchain_connection import web3, contract

owner = contract.functions.owner().call()
driver = web3.eth.accounts[1]
passenger = web3.eth.accounts[2]
fare = web3.to_wei(1, "ether")

def execute(function, sender, value=0):
    tx = function.transact({
        "from": sender,
        "value": value
    })
    receipt = web3.eth.wait_for_transaction_receipt(tx)

    if receipt.status != 1:
        raise RuntimeError("Transaction failed")

print("\n=== UrbanMove Final Lifecycle Test ===")

initial_balance = contract.functions.getContractBalance().call()

# Verify driver
if not contract.functions.verifiedDrivers(driver).call():
    execute(contract.functions.verifyDriver(driver), owner)

assert contract.functions.verifiedDrivers(driver).call()
print("[PASS] Driver verification")

# Create booking
execute(contract.functions.createBooking(fare), passenger)
booking_id = contract.functions.bookingCount().call()

assert contract.functions.bookings(booking_id).call()[4] == 0
print("[PASS] Booking creation")

# Pay fare
execute(contract.functions.payFare(booking_id), passenger, fare)

assert contract.functions.farePaid(booking_id).call()
assert contract.functions.getContractBalance().call() == initial_balance + fare
print("[PASS] Fare payment and escrow")

# Accept booking
execute(contract.functions.acceptBooking(booking_id), driver)

assert contract.functions.bookings(booking_id).call()[4] == 1
print("[PASS] Driver acceptance")

# Complete journey
execute(contract.functions.completeJourney(booking_id), driver)

assert contract.functions.bookings(booking_id).call()[4] == 2
print("[PASS] Journey completion")

# Release payment
driver_balance = web3.eth.get_balance(driver)

execute(contract.functions.releasePayment(booking_id), passenger)

assert web3.eth.get_balance(driver) == driver_balance + fare
assert not contract.functions.farePaid(booking_id).call()
assert contract.functions.getContractBalance().call() == initial_balance

print("[PASS] Payment released to driver")
print("[PASS] Contract balance restored")

print("\nALL LIFECYCLE TESTS PASSED")
