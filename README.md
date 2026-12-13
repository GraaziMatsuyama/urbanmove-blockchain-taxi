# UrbanMove - Blockchain Taxi Booking System

- Student Name: Grazielle Matsuyama Freitas
- Student ID: 2024251
- Institution: CCT College Dublin
- Programme: BSc (Hons) in Computing and Information Technology
- Module: Distributed Digital Transactions
- Lecturer: Dr Muhammad Iqbal
- Assessment: CA2
- Project: UrbanMove Blockchain Taxi Booking System
- Submission Date: 13 December 2026
- Academic Year: 2026/2027

## 1. Project Overview

UrbanMove is a blockchain-based taxi booking prototype developed for the Distributed Digital Transactions CA2 assessment at CCT College Dublin.

The project demonstrates how Ethereum smart contracts can improve transparency, transaction integrity and security in taxi booking and payment systems.

The prototype manages taxi bookings, driver verification, fare payments, journey completion, payment release and cancellation through a Solidity smart contract deployed on a local Ethereum blockchain.

## 2. Project Objectives

- Demonstrate the application of blockchain technology in taxi booking systems.
- Automate booking and payment processes using smart contracts.
- Improve transaction transparency and integrity.
- Prevent unauthorised booking and payment operations.
- Implement secure fare escrow and refund mechanisms.
- Demonstrate integration between blockchain development tools.
- Evaluate the functionality and security of the prototype through automated testing.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Solidity 0.8.20 | Smart contract development |
| Remix IDE | Compilation, deployment and testing |
| Ganache 7.9.2 | Local Ethereum blockchain |
| MetaMask | Wallet and blockchain connection |
| Python | Blockchain integration and automated testing |
| Web3.py | Communication with the smart contract |
| Bash Shell Script | Integration automation |
| Visual Studio Code | Source code development |
| Git and GitHub | Version control and documentation |

## 4. Main Features

- Taxi booking creation
- Secure fare payment and escrow
- Driver verification
- Booking acceptance by verified drivers
- Journey completion
- Conditional payment release
- Booking cancellation and refunds
- Access control and transaction validation
- Automated functional and security testing

## 5. Smart Contract Workflow

1. The passenger creates a taxi booking.
2. The passenger deposits the agreed fare into the smart contract.
3. A verified driver accepts the booking.
4. The assigned driver completes the journey.
5. The passenger authorises the payment release.
6. The smart contract transfers the fare to the driver.

Bookings can also be cancelled before acceptance, allowing eligible payments to be refunded automatically.

### Booking Status

| Status | Value | Description |
|---|---|---|
| Created | 0 | Booking has been created |
| Accepted | 1 | A verified driver has accepted the booking |
| Completed | 2 | The assigned driver has completed the journey |
| Cancelled | 3 | The passenger has cancelled the booking |

### User Roles

| Role | Responsibility |
|---|---|
| Contract Owner | Verifies and authorises drivers |
| Passenger | Creates bookings, pays fares, cancels bookings and releases payments |
| Verified Driver | Accepts bookings and completes journeys |
| Unverified User | Restricted from authorised driver operations |

## 6. Smart Contract Functions

| Function | Description |
|---|---|
| createBooking() | Creates a new taxi booking |
| payFare() | Deposits the fare into the smart contract |
| verifyDriver() | Authorises a driver |
| acceptBooking() | Allows a verified driver to accept a booking |
| completeJourney() | Marks the journey as completed |
| releasePayment() | Transfers the fare to the assigned driver |
| cancelBooking() | Cancels a booking and processes an eligible refund |
| getContractBalance() | Returns the current smart contract balance |

## 7. Project Structure

    urbanmove-blockchain-taxi/
    |
    |-- contracts/
    |   |-- UrbanMoveTaxi.sol
    |
    |-- scripts/
    |   |-- blockchain_connection.py
    |   |-- create_booking.py
    |   |-- contract_abi.json
    |   |-- contract_address.txt
    |   |-- run_integration.sh
    |
    |-- tests/
    |   |-- test_booking_lifecycle.py
    |   |-- test_security.py
    |
    |-- screenshots/
    |
    |-- documentation/
    |
    |-- .gitignore
    |-- requirements.txt
    |-- README.md

## 8. Installation and Configuration

### 8.1 Prerequisites

The following tools are required:

- Node.js and npm
- Python 3
- Ganache
- MetaMask browser extension
- Remix IDE
- Git

### 8.2 Start Ganache

Install Ganache using npm:

    npm install -g ganache@7.9.2

Start the local blockchain:

    ganache --server.port 8545 --chain.chainId 1337 --wallet.totalAccounts 10

The local blockchain should be available at:

    http://127.0.0.1:8545

Keep Ganache running throughout deployment and testing.

### 8.3 Configure MetaMask

Add a custom local network using the following configuration:

| Configuration | Value |
|---|---|
| Network Name | UrbanMove Local Blockchain |
| RPC URL | http://127.0.0.1:8545 |
| Chain ID | 1337 |
| Currency Symbol | ETH |

Import a Ganache test account into MetaMask.

Only development accounts should be used. Ganache ETH has no real monetary value.

Private keys and recovery phrases must not be shared or committed to GitHub.

### 8.4 Deploy the Smart Contract

1. Open Remix IDE at https://remix.ethereum.org/.
2. Import contracts/UrbanMoveTaxi.sol.
3. Select Solidity compiler version 0.8.20.
4. Select Shanghai as the EVM version.
5. Compile the smart contract.
6. Open Deploy and Run Transactions.
7. Select Browser Extension as the environment.
8. Connect MetaMask to the local Ganache network.
9. Deploy the UrbanMoveTaxi smart contract.
10. Confirm the deployment transaction in MetaMask.

Export the contract ABI to:

    scripts/contract_abi.json

Save the deployed contract address in:

    scripts/contract_address.txt

The contract address must be updated whenever a new deployment is performed.

The existing deployment address may become invalid if Ganache is restarted without persistent blockchain storage.

### 8.5 Configure Python

From the project root, create a virtual environment:

    python3 -m venv .venv

Activate the virtual environment on macOS or Linux:

    source .venv/bin/activate

Install the required dependencies:

    python -m pip install -r requirements.txt

The Python environment used during development was Python 3.14.6 with Web3.py 8.0.0.

## 9. Running the Integration

### 9.1 Blockchain Connection

Execute:

    python scripts/blockchain_connection.py

This script:

- Connects Python to the Ganache blockchain.
- Retrieves the blockchain Chain ID.
- Loads the contract address and ABI.
- Verifies that the smart contract exists.
- Retrieves the contract owner.
- Displays the total number of bookings.
- Displays the smart contract balance.

### 9.2 Create a Booking Using Python

Execute:

    python scripts/create_booking.py

This script demonstrates how a blockchain transaction can be submitted directly through Python using Web3.py.

The script creates a booking, waits for transaction confirmation and retrieves the booking details.

### 9.3 Shell Script Automation

Grant execution permission:

    chmod +x scripts/run_integration.sh

Run the automation script:

    ./scripts/run_integration.sh

The Shell Script activates the Python virtual environment and automatically executes the blockchain integration test.

## 10. Automated Testing

### 10.1 Booking Lifecycle Tests

Execute:

    python tests/test_booking_lifecycle.py

The automated lifecycle test validates:

- Driver verification
- Booking creation
- Fare payment and escrow
- Driver acceptance
- Journey completion
- Payment release to the driver
- Restoration of the contract balance

Expected final output:

    ALL LIFECYCLE TESTS PASSED

### 10.2 Security and Cancellation Tests

Execute:

    python tests/test_security.py

The automated security test validates:

- Rejection of unauthorised payments
- Duplicate payment prevention
- Rejection of unverified drivers
- Prevention of premature payment release
- Rejection of unauthorised cancellation
- Successful booking cancellation
- Escrow clearance following cancellation
- Rejection of payments after cancellation

Expected final output:

    ALL SECURITY TESTS PASSED

The rejection tests simulate contract calls to confirm that invalid operations revert. Successful lifecycle, payment and cancellation operations execute transactions on the local blockchain.

## 11. Smart Contract Design Principles

### Immutability

Once deployed, the smart contract code cannot be directly modified. Changes require a new deployment.

### Transparency

Blockchain transactions and smart contract events provide a traceable record of booking and payment activities.

### Decentralisation

Blockchain technology can reduce dependence on centralised transaction processing. However, this prototype uses a local blockchain and retains centralised driver authorisation through the contract owner.

### Automation

Smart contracts automatically enforce predefined conditions for booking acceptance, fare payments, refunds and payment release.

## 12. Security and Privacy

The smart contract implements several security mechanisms:

- Role-based access control
- Driver verification
- Booking status validation
- Fare amount validation
- Duplicate payment prevention
- Conditional payment release
- Cancellation restrictions
- State updates before external payment transfers

Personal information, passenger identities, contact details and precise journey locations should be stored securely off-chain rather than directly on the blockchain.

Blockchain wallet addresses are pseudonymous and do not guarantee complete anonymity.

A production implementation would require additional privacy controls, secure data storage, access management and compliance procedures.

## 13. Ethical and Legal Considerations

A blockchain-based taxi booking system must consider:

- Passenger privacy and personal data protection.
- Transparency and fairness in payment processing.
- Responsible handling of journey and location information.
- Driver licensing and verification.
- Accessibility for users with limited technical knowledge.
- Consumer protection and dispute resolution.
- Compliance with the General Data Protection Regulation (GDPR).
- Compliance with the Irish Data Protection Act 2018.
- Compliance with applicable Irish taxi and SPSV regulations.

Blockchain technology alone does not guarantee legal or regulatory compliance.

## 14. Prototype Limitations

- The system operates on a local development blockchain.
- Ganache ETH has no real monetary value.
- Driver verification relies on the contract owner.
- Driver authorisation does not independently verify official taxi licences.
- Journey completion relies on participant confirmation.
- Payment release requires passenger authorisation.
- A passenger may delay payment release after journey completion.
- Cancellation is only supported before driver acceptance.
- Dispute resolution and payment timeouts are not implemented.
- GPS tracking and external data verification are not implemented.
- Full GDPR compliance requires additional organisational and technical controls.
- The prototype has not undergone an independent security audit.

## 15. Testing Evidence

The screenshots directory contains numbered evidence of the development, deployment, integration and testing processes.

| Screenshots | Description |
|---|---|
| 01-03 | Smart contract compilation, deployment and initial state |
| 04-07 | Booking creation and booking details |
| 08-14 | Fare payment and payment validation |
| 15-22 | Driver acceptance, journey completion and payment release |
| 23-27 | Booking cancellation, refunds and security validation |
| 28-33 | Driver verification and access control |
| 34-39 | Ganache, MetaMask and Remix integration |
| 40-42 | Python integration and Shell Script automation |
| 43-44 | Automated lifecycle and security tests |

These screenshots provide supporting evidence of the implementation and testing activities completed throughout the project.

## 16. Version Control

Git and GitHub were used throughout the development process to maintain version control and document project progress.

The development was organised into incremental commits covering:

- Initial repository configuration
- Project structure and documentation
- Smart contract development
- Booking and payment functionality
- Journey completion and refunds
- Driver verification and access control
- Blockchain integration
- Automated testing
- Final documentation

## 17. Future Improvements

Potential improvements for a production-ready system include:

- Mobile and web application interfaces
- Secure off-chain passenger data storage
- Integration with official driver licensing systems
- GPS-based journey verification
- Automated dispute resolution
- Payment release timeouts
- Driver authorisation revocation
- Independent smart contract security auditing
- Deployment to a distributed blockchain network

## 18. Conclusion

The UrbanMove prototype demonstrates how blockchain technology and smart contracts can support a transparent and automated taxi booking and payment system.

The implementation integrates Solidity, Remix IDE, Ganache, MetaMask, Python and Shell scripting to demonstrate the complete booking lifecycle and transaction validation.

Automated functional and security tests provide evidence of the implemented booking, payment, driver verification and cancellation mechanisms.

Although further development is required for real-world deployment, the prototype demonstrates the potential benefits and limitations of blockchain-based transport services.

## 19. Disclaimer

This project was developed for educational purposes as part of the Distributed Digital Transactions CA2 assessment at CCT College Dublin.

The prototype is not intended for production use or real financial transactions.