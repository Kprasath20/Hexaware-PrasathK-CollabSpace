
const d = db.getSiblingDB("DailyAssignment");

// Drop old collection if it exists
d.customerActivity.drop();

// Create capped collection
d.createCollection("customerActivity", {
    capped: true,
    size: 1048576,
    max: 1000
});

// Prepare 20 login activity documents
const docs = [];

for (let i = 1; i <= 20; i++) {
    docs.push({
        customerId: "CUST-01",
        event: "login",
        device: i % 2 ? "web" : "mobile",
        occurredAt: new Date(Date.now() - i * 60000)
    });
}

// Insert activity records
d.customerActivity.insertMany(docs);

// Display latest five login events
print("Last five login events:");

printjson(
    d.customerActivity
        .find({ customerId: "CUST-01", event: "login" })
        .sort({ occurredAt: -1 })
        .limit(5)
        .toArray()
);
