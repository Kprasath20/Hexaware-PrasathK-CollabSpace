
// Flight Seat Booking using MongoDB Transactions
// Requires a replica set or sharded cluster.

// 1. Select database
const d = db.getSiblingDB("DailyAssignment");

// 2. Drop existing collections
d.flightSeats.drop();
d.flightBookings.drop();

// 3. Insert flight seat records
d.flightSeats.insertMany([
    { _id: 1, flightId: 100, seatNo: "1A", status: "Available" },
    { _id: 2, flightId: 100, seatNo: "1B", status: "Available" }
]);

// 4. Start MongoDB session
const session = db.getMongo().startSession();

try {
    const x = session.getDatabase("DailyAssignment");

    // 5. Start transaction
    session.startTransaction();

    // 6. Book an available seat
    const result = x.flightSeats.updateOne(
        { _id: 1, status: "Available" },
        { $set: { status: "Booked" } }
    );

    if (result.modifiedCount !== 1) {
        throw new Error("Seat already booked");
    }

    // 7. Insert booking details
    x.flightBookings.insertOne({
        seatId: 1,
        passenger: "Passenger A",
        fare: 4500,
        bookedAt: new Date()
    });

    // 8. Commit transaction
    session.commitTransaction();

    print("Booking committed successfully.");

} catch (e) {

    // 9. Rollback if booking fails
    session.abortTransaction();

    print("Booking failed: " + e.message);

} finally {

    // 10. End session
    session.endSession();
}

// 11. Display final seat status
print("\nFlight seat status:");
printjson(d.flightSeats.find().toArray());

// 12. Display booking details
print("\nFlight booking details:");
printjson(d.flightBookings.find().toArray());
