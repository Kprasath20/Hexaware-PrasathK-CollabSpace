
// Day 5 Set 1 – Product Reviews

const dbx = db.getSiblingDB("DailyAssignment");

// Drop existing collection if it exists
dbx.reviews.drop();

// Create collection with schema validation
dbx.createCollection("reviews", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "sku",
        "customerAlias",
        "reviewText",
        "rating",
        "createdAt"
      ],
      properties: {
        sku: { bsonType: "string" },
        customerAlias: { bsonType: "string" },
        reviewText: { bsonType: "string" },
        rating: {
          bsonType: "int",
          minimum: 1,
          maximum: 5
        },
        createdAt: { bsonType: "date" }
      }
    }
  }
});

// Insert 10 reviews
dbx.reviews.insertMany([
  {sku:"SKU-001",customerAlias:"C01",reviewText:"Good quality",rating:5,createdAt:new Date()},
  {sku:"SKU-002",customerAlias:"C02",reviewText:"Value for money",rating:4,createdAt:new Date()},
  {sku:"SKU-003",customerAlias:"C03",reviewText:"Average",rating:3,createdAt:new Date()},
  {sku:"SKU-004",customerAlias:"C04",reviewText:"Excellent",rating:5,createdAt:new Date()},
  {sku:"SKU-005",customerAlias:"C05",reviewText:"Could improve",rating:2,createdAt:new Date()},
  {sku:"SKU-006",customerAlias:"C06",reviewText:"Nice",rating:4,createdAt:new Date()},
  {sku:"SKU-007",customerAlias:"C07",reviewText:"Poor packaging",rating:2,createdAt:new Date()},
  {sku:"SKU-008",customerAlias:"C08",reviewText:"Recommended",rating:5,createdAt:new Date()},
  {sku:"SKU-009",customerAlias:"C09",reviewText:"Works well",rating:4,createdAt:new Date()},
  {sku:"SKU-010",customerAlias:"C10",reviewText:"Not bad",rating:3,createdAt:new Date()}
]);

// Find reviews with rating >= 4
print("Reviews with rating >= 4:");
printjson(dbx.reviews.find({rating: {$gte: 4}}).toArray());

// Update one review
dbx.reviews.updateOne(
  {sku: "SKU-003"},
  {$set: {reviewText: "Updated: average quality"}}
);

// Delete one review
dbx.reviews.deleteOne({sku: "SKU-010"});

// Display final records
print("Final reviews:");
printjson(dbx.reviews.find().toArray());
