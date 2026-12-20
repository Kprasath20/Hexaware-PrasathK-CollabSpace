
// Day 6 Set 3 - Telecom Usage Analysis

const d = db.getSiblingDB("DailyAssignment");

// 1. Drop existing collection
d.usageEvents.drop();

// 2. Insert usage records
d.usageEvents.insertMany([
    {
        subscriber: "S1",
        tower: "T1",
        startedAt: new Date("2026-12-01T09:00:00Z"),
        durationSeconds: 300,
        dataMB: 20
    },
    {
        subscriber: "S2",
        tower: "T1",
        startedAt: new Date("2026-12-01T09:20:00Z"),
        durationSeconds: 120,
        dataMB: 10
    },
    {
        subscriber: "S1",
        tower: "T2",
        startedAt: new Date("2026-12-01T10:00:00Z"),
        durationSeconds: 600,
        dataMB: 50
    },
    {
        subscriber: "S3",
        tower: "T1",
        startedAt: new Date("2026-12-01T10:30:00Z"),
        durationSeconds: 180,
        dataMB: 15
    }
]);

// REPORT 1: Hourly data usage
print("\n1. HOURLY USAGE");

printjson(
    d.usageEvents.aggregate([
        {
            $group: {
                _id: {
                    $dateTrunc: {
                        date: "$startedAt",
                        unit: "hour"
                    }
                },
                dataMB: { $sum: "$dataMB" }
            }
        },
        { $sort: { _id: 1 } }
    ]).toArray()
);

// REPORT 2: Average session length
print("\n2. AVERAGE SESSION LENGTH");

printjson(
    d.usageEvents.aggregate([
        {
            $group: {
                _id: null,
                averageSeconds: { $avg: "$durationSeconds" }
            }
        },
        {
            $project: {
                _id: 0,
                averageSeconds: { $round: ["$averageSeconds", 2] }
            }
        }
    ]).toArray()
);

// REPORT 3: Busiest cell tower
print("\n3. BUSIEST CELL TOWER");

printjson(
    d.usageEvents.aggregate([
        {
            $group: {
                _id: "$tower",
                sessions: { $sum: 1 }
            }
        },
        { $sort: { sessions: -1, _id: 1 } },
        { $limit: 1 }
    ]).toArray()
);

print("\nDay 6 Set 3 MongoDB execution completed.");
