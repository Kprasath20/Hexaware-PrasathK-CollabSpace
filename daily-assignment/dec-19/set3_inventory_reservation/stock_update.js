
// Atomic Inventory Stock Reservation

const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collection
d.inventoryProducts.drop();

// 2. Insert product inventory
d.inventoryProducts.insertMany([
    { _id: 1, name: "Laptop", stock: 5 },
    { _id: 2, name: "Mouse", stock: 50 }
]);

// 3. Reserve 2 units atomically
const result = d.inventoryProducts.updateOne(
    {
        _id: 1,
        stock: { $gte: 2 }
    },
    {
        $inc: { stock: -2 }
    }
);

// 4. Check reservation result
if (result.modifiedCount !== 1) {
    print("Reservation rejected: insufficient stock");
} else {
    print("Reserved 2 units atomically");
}

// 5. Display updated inventory
print("\nUpdated inventory:");
printjson(d.inventoryProducts.find().toArray());
