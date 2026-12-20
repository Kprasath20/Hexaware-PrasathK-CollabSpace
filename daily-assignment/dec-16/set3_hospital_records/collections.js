
const d = db.getSiblingDB("DailyAssignment");

// Drop existing collection
d.clinicalNotes.drop();

// Create collection with schema validation
d.createCollection("clinicalNotes", {
    validator: {
        $jsonSchema: {
            bsonType: "object",
            required: ["patientId", "diagnosis", "createdAt"],
            properties: {
                patientId: { bsonType: "string" },
                diagnosis: { bsonType: "string" },
                createdAt: { bsonType: "date" },
                prescription: { bsonType: "string" },
                observations: { bsonType: "object" },
                followUp: { bsonType: "object" }
            }
        }
    }
});

// Insert clinical records
d.clinicalNotes.insertMany([
    {
        patientId: "P001",
        diagnosis: "Migraine",
        prescription: "Medication A",
        createdAt: new Date(),
        observations: { painScale: 5 }
    },
    {
        patientId: "P002",
        diagnosis: "Fracture",
        createdAt: new Date(),
        observations: {
            site: "left wrist",
            xray: "requested"
        },
        followUp: {
            days: 14,
            department: "Orthopaedics"
        }
    }
]);

// Retrieve migraine records
print("Migraine clinical records:");
printjson(
    d.clinicalNotes.find({ diagnosis: "Migraine" }).toArray()
);
