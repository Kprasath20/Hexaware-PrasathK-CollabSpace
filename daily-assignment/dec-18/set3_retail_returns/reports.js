
// Product Returns and Refund Management using MongoDB

const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collections
d.returnFeedback.drop();
d.returnCustomers.drop();
d.returnRefunds.drop();

// 2. Insert customers
d.returnCustomers.insertMany([
    { _id: 1, name: "Asha" },
    { _id: 2, name: "Bala" }
]);

// 3. Insert return feedback records
d.returnFeedback.insertMany([
    {
        _id: 1,
        customerId: 1,
        product: "Laptop",
        store: "Central",
        reason: "Damaged"
    },
    {
        _id: 2,
        customerId: 2,
        product: "Mouse",
        store: "North Mall",
        reason: "Wrong item"
    }
]);

// 4. Insert refund records
d.returnRefunds.insertMany([
    {
        returnId: 1,
        amount: 500,
        date: new Date()
    }
]);

// REPORT 1: Returns with refund details
print("\n1. RETURNS WITH REFUND LOOKUP");

printjson(
    d.returnFeedback.aggregate([
        {
            $lookup: {
                from: "returnRefunds",
                localField: "_id",
                foreignField: "returnId",
                as: "refund"
            }
        }
    ]).toArray()
);

// REPORT 2: Customer return history
print("\n2. CUSTOMER RETURN HISTORY");

printjson(
    d.returnCustomers.aggregate([
        {
            $lookup: {
                from: "returnFeedback",
                localField: "_id",
                foreignField: "customerId",
                as: "returns"
            }
        }
    ]).toArray()
);

// REPORT 3: Refund totals by store
print("\n3. REFUND TOTALS BY STORE");

printjson(
    d.returnFeedback.aggregate([
        {
            $lookup: {
                from: "returnRefunds",
                localField: "_id",
                foreignField: "returnId",
                as: "refund"
            }
        },
        {
            $unwind: {
                path: "$refund",
                preserveNullAndEmptyArrays: true
            }
        },
        {
            $group: {
                _id: "$store",
                refundValue: {
                    $sum: {
                        $ifNull: ["$refund.amount", 0]
                    }
                }
            }
        },
        { $sort: { refundValue: -1 } }
    ]).toArray()
);

print("\nReturns and refunds execution completed.");
