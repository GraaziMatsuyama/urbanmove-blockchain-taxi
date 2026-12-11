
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
    mapping(address => bool) public verifiedDrivers;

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

    event BookingAccepted(
        uint256 indexed bookingId,
        address indexed driver
    );

    function acceptBooking(uint256 _bookingId) public {
        
            require(
            verifiedDrivers[msg.sender],
            "Driver is not verified"
        );

        require(
            _bookingId > 0 && _bookingId <= bookingCount,
            "Booking does not exist"
        );

        Booking storage booking = bookings[_bookingId];

        require(
            booking.status == BookingStatus.Created,
            "Booking is not available"
        );

        require(
            farePaid[_bookingId],
            "Fare must be paid first"
        );

        require(
            msg.sender != booking.passenger,
            "Passenger cannot be the driver"
        );

        booking.driver = msg.sender;
        booking.status = BookingStatus.Accepted;

        emit BookingAccepted(_bookingId, msg.sender);
    }

    event JourneyCompleted(
        uint256 indexed bookingId,
        address indexed driver
    );

    function completeJourney(uint256 _bookingId) public {
        require(
            _bookingId > 0 && _bookingId <= bookingCount,
            "Booking does not exist"
        );

        Booking storage booking = bookings[_bookingId];

        require(
            msg.sender == booking.driver,
            "Only the assigned driver can complete the journey"
        );

        require(
            booking.status == BookingStatus.Accepted,
            "Booking must be accepted first"
        );

        booking.status = BookingStatus.Completed;

        emit JourneyCompleted(_bookingId, msg.sender);
    }

    event PaymentReleased(
        uint256 indexed bookingId,
        address indexed driver,
        uint256 amount
    );

    function releasePayment(uint256 _bookingId) public {
        require(
            _bookingId > 0 && _bookingId <= bookingCount,
            "Booking does not exist"
        );

        Booking storage booking = bookings[_bookingId];

        require(
            msg.sender == booking.passenger,
            "Only the passenger can release payment"
        );

        require(
            booking.status == BookingStatus.Completed,
            "Journey must be completed first"
        );

        require(
            farePaid[_bookingId],
            "No pending payment"
        );

        farePaid[_bookingId] = false;

        (bool success, ) = payable(booking.driver).call{
            value: booking.fare
        }("");

        require(success, "Payment transfer failed");

        emit PaymentReleased(
            _bookingId,
            booking.driver,
            booking.fare
        );
    }

    event BookingCancelled(
        uint256 indexed bookingId,
        address indexed passenger,
        uint256 refundAmount
    );

    function cancelBooking(uint256 _bookingId) public {
        require(
            _bookingId > 0 && _bookingId <= bookingCount,
            "Booking does not exist"
        );

        Booking storage booking = bookings[_bookingId];

        require(
            msg.sender == booking.passenger,
            "Only the passenger can cancel"
        );

        require(
            booking.status == BookingStatus.Created,
            "Booking cannot be cancelled"
        );

        booking.status = BookingStatus.Cancelled;

        uint256 refundAmount = 0;

        if (farePaid[_bookingId]) {
            farePaid[_bookingId] = false;
            refundAmount = booking.fare;

            (bool success, ) = payable(booking.passenger).call{
                value: refundAmount
            }("");

            require(success, "Refund failed");
        }

        emit BookingCancelled(
            _bookingId,
            msg.sender,
            refundAmount
        );
    }


    event DriverVerified(address indexed driver);

    function verifyDriver(address _driver) public {
        require(
            msg.sender == owner,
            "Only the owner can verify drivers"
        );

        require(
            _driver != address(0),
            "Invalid driver address"
        );

        require(
            !verifiedDrivers[_driver],
            "Driver already verified"
        );

        verifiedDrivers[_driver] = true;

        emit DriverVerified(_driver);
    }


}
