
// Loan Management using MongoDB $lookup

const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collections
d.loanDocs.drop();
d.loanCustomers.drop();
d.loanRepayments.drop();

// 2. Insert loan customers
d.loanCustomers.insertMany([
    { _id: 1, name: "Asha" },
    { _id: 2, name: "Bala" }
]);

// 3. Insert loan documents
d.loanDocs.insertMany([
    { _id: 101, customerId: 1, principal: 500000 },
    { _id: 102, customerId: 2, principal: 300000 }
]);

// 4. Insert loan repayments
d.loanRepayments.insertMany([
    {
        loanId: 101,
        amount: 10000,
        date: new Date("2026-11-01")
    },
    {
        loanId: 101,
        amount: 15000,
        date: new Date("2026-12-01")
    },
    {
        loanId: 102,
        amount: 5000,
        date: new Date("2026-10-01")
    }
]);

// REPORT 1: Loans with customer details
print("\n1. LOAN + CUSTOMER");

printjson(
    d.loanDocs.aggregate([
        {
            $lookup: {
                from: "loanCustomers",
                localField: "customerId",
                foreignField: "_id",
                as: "customer"
            }
        }
    ]).toArray()
);

// REPORT 2: Loans with repayment lists
print("\n2. LOAN + REPAYMENT LIST");

printjson(
    d.loanDocs.aggregate([
        {
            $lookup: {
                from: "loanRepayments",
                localField: "_id",
                foreignField: "loanId",
                as: "repayments"
            }
        }
    ]).toArray()
);

// REPORT 3: Last repayment per loan
print("\n3. LAST REPAYMENT PER LOAN");

printjson(
    d.loanDocs.aggregate([
        {
            $lookup: {
                from: "loanRepayments",
                let: { id: "$_id" },
                pipeline: [
                    {
                        $match: {
                            $expr: {
                                $eq: ["$loanId", "$$id"]
                            }
                        }
                    },
                    { $sort: { date: -1 } },
                    { $limit: 1 }
                ],
                as: "lastRepayment"
            }
        }
    ]).toArray()
);

print("\nLoan management execution completed.");
