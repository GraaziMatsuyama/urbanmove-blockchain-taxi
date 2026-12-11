
import json
from pathlib import Path
from web3 import Web3

# Connect to the local Ganache blockchain
web3 = Web3(Web3.HTTPProvider("http://127.0.0.1:8545"))

if not web3.is_connected():
    raise ConnectionError("Failed to connect to Ganache")

print("=== UrbanMove Blockchain Integration ===")
print("Blockchain connection: SUCCESS")
print("Chain ID:", web3.eth.chain_id)
print("Current block:", web3.eth.block_number)

# Load contract address and ABI
base_path = Path(__file__).resolve().parent

with open(base_path / "contract_address.txt") as file:
    contract_address = file.read().strip()

with open(base_path / "contract_abi.json") as file:
    contract_abi = json.load(file)

contract_address = Web3.to_checksum_address(contract_address)

# Connect to the deployed smart contract
if not web3.eth.get_code(contract_address):
    raise RuntimeError("No contract found at this address")

contract = web3.eth.contract(
    address=contract_address,
    abi=contract_abi
)

print("Smart contract connection: SUCCESS")
print("Contract address:", contract_address)

# Read smart contract information
owner = contract.functions.owner().call()
booking_count = contract.functions.bookingCount().call()
balance = contract.functions.getContractBalance().call()

print("Contract owner:", owner)
print("Total bookings:", booking_count)
print("Contract balance:", web3.from_wei(balance, "ether"), "ETH")

print("Integration test completed successfully.")
