
// Shipment and Delivery Management using MongoDB $lookup

const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collections
d.shipments.drop();
d.deliveryEvents.drop();
d.customers.drop();
d.carriers.drop();

// 2. Insert customers
d.customers.insertMany([
    { _id: 1, name: "Asha" },
    { _id: 2, name: "Bala" }
]);

// 3. Insert carriers
d.carriers.insertMany([
    { _id: 1, name: "FastShip" },
    { _id: 2, name: "RoadRunner" }
]);

// 4. Insert shipments
d.shipments.insertMany([
    { _id: 1, customerId: 1, carrierId: 1, cost: 500 },
    { _id: 2, customerId: 2, carrierId: 2, cost: 700 }
]);

// 5. Insert delivery events
d.deliveryEvents.insertMany([
    { shipmentId: 1, event: "Picked" },
    { shipmentId: 1, event: "Delivered" },
    { shipmentId: 2, event: "Delivered" }
]);

// REPORT 1: Shipments with delivery events
print("\n1. SHIPMENTS + DELIVERY EVENTS");

printjson(
    d.shipments.aggregate([
        {
            $lookup: {
                from: "deliveryEvents",
                localField: "_id",
                foreignField: "shipmentId",
                as: "events"
            }
        }
    ]).toArray()
);

// REPORT 2: Customers with their shipments
print("\n2. CUSTOMERS + SHIPMENTS");

printjson(
    d.customers.aggregate([
        {
            $lookup: {
                from: "shipments",
                localField: "_id",
                foreignField: "customerId",
                as: "shipments"
            }
        }
    ]).toArray()
);

// REPORT 3: Carriers with shipment statistics
print("\n3. CARRIERS + SHIPMENT STATISTICS");

printjson(
    d.carriers.aggregate([
        {
            $lookup: {
                from: "shipments",
                localField: "_id",
                foreignField: "carrierId",
                as: "shipments"
            }
        },
        {
            $project: {
                _id: 1,
                name: 1,
                shipmentCount: { $size: "$shipments" },
                averageCost: { $avg: "$shipments.cost" }
            }
        }
    ]).toArray()
);

print("\nShipment management execution completed.");
