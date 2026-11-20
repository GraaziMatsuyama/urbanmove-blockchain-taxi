
 // SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UrbanMoveTaxi {

    address public owner;
    uint256 public bookingCount;

    enum BookingStatus {
        Created,
        Accepted,
        Completed,
        Cancelled
    }

    struct Booking {
        uint256 bookingId;
        address passenger;
        address driver;
        uint256 fare;
        BookingStatus status;
    }

    mapping(uint256 => Booking) public bookings;

    constructor() {
        owner = msg.sender;
    }
}
