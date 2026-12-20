
// Day 6 Set 1 - Retail Sales Reporting
const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collections
d.salesOrders.drop();
d.salesOrderItems.drop();
d.salesProducts.drop();

// 2. Insert products
d.salesProducts.insertMany([
    { _id: 1, name: "Laptop", category: "Electronics" },
    { _id: 2, name: "Mouse", category: "Electronics" },
    { _id: 3, name: "Chair", category: "Home" }
]);

// 3. Insert orders
d.salesOrders.insertMany([
    {
        _id: 101,
        customer: "Asha",
        city: "Coimbatore",
        date: new Date("2026-11-01")
    },
    {
        _id: 102,
        customer: "Bala",
        city: "Chennai",
        date: new Date("2026-12-02")
    }
]);

// 4. Insert order items
d.salesOrderItems.insertMany([
    { orderId: 101, productId: 1, qty: 1, price: 50000 },
    { orderId: 101, productId: 2, qty: 2, price: 700 },
    { orderId: 102, productId: 3, qty: 1, price: 3500 }
]);

// REPORT 1: Month-wise sales
print("\n1. MONTH-WISE SALES");

printjson(
    d.salesOrderItems.aggregate([
        {
            $lookup: {
                from: "salesOrders",
                localField: "orderId",
                foreignField: "_id",
                as: "o"
            }
        },
        { $unwind: "$o" },
        {
            $group: {
                _id: {
                    $dateToString: {
                        format: "%Y-%m",
                        date: "$o.date"
                    }
                },
                revenue: {
                    $sum: { $multiply: ["$qty", "$price"] }
                }
            }
        },
        { $sort: { _id: 1 } }
    ]).toArray()
);

// REPORT 2: Top products by revenue
print("\n2. TOP PRODUCTS BY REVENUE");

printjson(
    d.salesOrderItems.aggregate([
        {
            $group: {
                _id: "$productId",
                revenue: {
                    $sum: { $multiply: ["$qty", "$price"] }
                }
            }
        },
        {
            $lookup: {
                from: "salesProducts",
                localField: "_id",
                foreignField: "_id",
                as: "product"
            }
        },
        { $unwind: "$product" },
        {
            $project: {
                _id: 0,
                productName: "$product.name",
                revenue: 1
            }
        },
        { $sort: { revenue: -1 } },
        { $limit: 5 }
    ]).toArray()
);

// REPORT 3: Average basket value
print("\n3. AVERAGE BASKET VALUE");

printjson(
    d.salesOrderItems.aggregate([
        {
            $group: {
                _id: "$orderId",
                basket: {
                    $sum: { $multiply: ["$qty", "$price"] }
                }
            }
        },
        {
            $group: {
                _id: null,
                averageBasket: { $avg: "$basket" }
            }
        },
        {
            $project: {
                _id: 0,
                averageBasket: { $round: ["$averageBasket", 2] }
            }
        }
    ]).toArray()
);

print("\nDay 6 Set 1 MongoDB execution completed.");
