
// Bank Account Transfer using MongoDB Transactions
// Requires a replica set or sharded cluster.
// Transactions are not supported on standalone MongoDB servers.

const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collection
d.bankAccounts.drop();

// 2. Insert initial bank account records
d.bankAccounts.insertMany([
    { _id: 1, balance: 10000, status: "Active" },
    { _id: 2, balance: 5000, status: "Active" }
]);

// 3. Start MongoDB session
const session = db.getMongo().startSession();

try {
    const sdb = session.getDatabase("DailyAssignment");

    // 4. Start transaction
    session.startTransaction();

    // 5. Check source and destination accounts
    const from = sdb.bankAccounts.findOne({
        _id: 1,
        status: "Active"
    });

    const to = sdb.bankAccounts.findOne({
        _id: 2,
        status: "Active"
    });

    if (!from || !to || from.balance < 1000) {
        throw new Error("Account invalid or insufficient balance");
    }

    // 6. Debit source account
    const debit = sdb.bankAccounts.updateOne(
        {
            _id: 1,
            status: "Active",
            balance: { $gte: 1000 }
        },
        {
            $inc: { balance: -1000 }
        }
    );

    if (debit.modifiedCount !== 1) {
        throw new Error("Source account changed or has insufficient funds");
    }

    // 7. Credit destination account
    const credit = sdb.bankAccounts.updateOne(
        {
            _id: 2,
            status: "Active"
        },
        {
            $inc: { balance: 1000 }
        }
    );

    if (credit.modifiedCount !== 1) {
        throw new Error("Destination account missing or inactive");
    }

    // 8. Commit transaction
    session.commitTransaction();

    print("Transfer committed successfully.");

} catch (e) {

    // 9. Rollback transaction if an error occurs
    session.abortTransaction();

    print("Transfer rolled back: " + e.message);

} finally {

    // 10. End session
    session.endSession();
}

// 11. Display final account balances
print("\nFinal bank account balances:");

printjson(d.bankAccounts.find().sort({ _id: 1 }).toArray());
