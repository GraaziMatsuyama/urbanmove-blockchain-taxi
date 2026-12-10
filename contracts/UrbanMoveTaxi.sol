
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

    event BookingCreated(
        uint256 indexed bookingId,
        address indexed passenger,
        uint256 fare
    );

    function createBooking(uint256 _fare) public {
        require(_fare > 0, "Fare must be greater than zero");

        bookingCount++;

        bookings[bookingCount] = Booking({
            bookingId: bookingCount,
            passenger: msg.sender,
            driver: address(0),
            fare: _fare,
            status: BookingStatus.Created
        });

        emit BookingCreated(bookingCount, msg.sender, _fare);
    }

}
