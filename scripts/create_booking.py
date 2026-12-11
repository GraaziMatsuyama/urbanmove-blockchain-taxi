
from blockchain_connection import web3, contract

# Select the passenger test account
passenger = web3.eth.accounts[2]

# Set the taxi fare to 1 ETH
fare = web3.to_wei(1, "ether")

print("\n=== Python Booking Transaction ===")
print("Passenger:", passenger)

# Create a booking on the blockchain
transaction = contract.functions.createBooking(fare).transact({
    "from": passenger
})

# Wait for transaction confirmation
receipt = web3.eth.wait_for_transaction_receipt(transaction)

if receipt.status != 1:
    raise RuntimeError("Booking transaction failed")

# Retrieve the new booking
booking_id = contract.functions.bookingCount().call()
booking = contract.functions.bookings(booking_id).call()

print("Transaction status: SUCCESS")
print("Transaction hash:", transaction.hex())
print("Booking ID:", booking_id)
print("Passenger:", booking[1])
print("Fare:", web3.from_wei(booking[3], "ether"), "ETH")
print("Booking status:", booking[4], "(Created)")
print("Booking created successfully using Python.")
