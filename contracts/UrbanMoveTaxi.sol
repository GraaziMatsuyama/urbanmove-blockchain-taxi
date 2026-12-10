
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
    mapping(uint256 => bool) public farePaid;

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

    event FarePaid(
        uint256 indexed bookingId,
        address indexed passenger,
        uint256 amount
    );

    function payFare(uint256 _bookingId) public payable {
        require(
            _bookingId > 0 && _bookingId <= bookingCount,
            "Booking does not exist"
        );

        Booking storage booking = bookings[_bookingId];

        require(
            msg.sender == booking.passenger,
            "Only the passenger can pay"
        );

        require(
            booking.status == BookingStatus.Created,
            "Invalid booking status"
        );

        require(
            !farePaid[_bookingId],
            "Fare already paid"
        );

        require(
            msg.value == booking.fare,
            "Incorrect payment amount"
        );

        farePaid[_bookingId] = true;

        emit FarePaid(_bookingId, msg.sender, msg.value);
    }

    function getContractBalance() public view returns (uint256) {
        return address(this).balance;
    }

}
