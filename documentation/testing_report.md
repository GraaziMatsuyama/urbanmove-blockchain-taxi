
# UrbanMove - Testing Report

## Student Information

- Student: Grazielle Matsuyama Freitas
- Student ID: 2024251
- Module: Distributed Digital Transactions
- Assessment: CA2
- Institution: CCT College Dublin

## 1. Testing Objective

The objective of testing was to evaluate the functionality,
security and transaction integrity of the UrbanMove
blockchain taxi booking prototype.

## 2. Testing Environment

- Solidity 0.8.20
- Shanghai EVM
- Remix IDE
- Ganache 7.9.2
- MetaMask
- Python 3.14.6
- Web3.py 8.0.0
- Chain ID: 1337
- Local RPC: http://127.0.0.1:8545

## 3. Functional Testing Results

| Test | Expected Result | Result |
|---|---|---|
| Contract deployment | Successful deployment | PASS |
| Booking creation | Booking stored successfully | PASS |
| Fare payment | Fare deposited into escrow | PASS |
| Driver verification | Driver authorised by owner | PASS |
| Booking acceptance | Status updated to Accepted | PASS |
| Journey completion | Status updated to Completed | PASS |
| Payment release | Fare transferred to driver | PASS |
| Booking cancellation | Status updated to Cancelled | PASS |
| Refund | Escrow cleared after cancellation | PASS |

## 4. Security Testing Results

| Test | Expected Result | Result |
|---|---|---|
| Invalid fare | Transaction rejected | PASS |
| Incorrect payment amount | Transaction rejected | PASS |
| Duplicate payment | Transaction rejected | PASS |
| Unauthorised payment | Transaction rejected | PASS |
| Unauthorised journey completion | Transaction rejected | PASS |
| Unauthorised payment release | Transaction rejected | PASS |
| Duplicate cancellation | Transaction rejected | PASS |
| Unauthorised cancellation | Transaction rejected | PASS |
| Unauthorised driver verification | Transaction rejected | PASS |
| Unverified driver acceptance | Transaction rejected | PASS |
| Premature payment release | Operation rejected | PASS |
| Payment after cancellation | Operation rejected | PASS |

## 5. Integration Testing

| Integration | Result |
|---|---|
| Remix and Ganache | PASS |
| MetaMask and Ganache | PASS |
| Smart contract deployment through MetaMask | PASS |
| Python blockchain connection | PASS |
| Python booking transaction | PASS |
| Shell Script automation | PASS |

## 6. Automated Testing

Two Python test scripts were implemented:

- tests/test_booking_lifecycle.py
- tests/test_security.py

The lifecycle test validates the complete booking process,
including payment release and contract balance restoration.

The security test validates access restrictions, invalid
operations, cancellation and escrow clearance.

Negative automated tests use simulated contract calls.
Successful operations execute transactions on Ganache.

## 7. Screenshot Evidence

| Evidence | Description |
|---|---|
| Screenshots 01-07 | Compilation, deployment and booking |
| Screenshots 08-14 | Payment and validation |
| Screenshots 15-22 | Journey lifecycle and payment release |
| Screenshots 23-27 | Cancellation and refunds |
| Screenshots 28-33 | Driver verification and access control |
| Screenshots 34-39 | Blockchain and wallet integration |
| Screenshots 40-42 | Python and Shell integration |
| Screenshot 43 | Automated lifecycle testing |
| Screenshot 44 | Automated security testing |

All supporting screenshots are available in the
screenshots directory.

## 8. Testing Limitations

- Testing was conducted on a local blockchain.
- All accounts and funds were used for development only.
- Performance under high transaction volumes was not tested.
- External GPS and driver licensing systems were not tested.
- GDPR compliance was not independently assessed.
- No independent smart contract security audit was conducted.
- The tests do not guarantee the absence of vulnerabilities.

## 9. Conclusion

The testing results demonstrate that the UrbanMove prototype
supports its intended booking, payment, driver verification
and cancellation processes.

The implemented access controls reject the tested
unauthorised operations, while automated tests provide
repeatable validation of the main smart contract functions.

Further testing and independent security assessment would
be required before production deployment.
