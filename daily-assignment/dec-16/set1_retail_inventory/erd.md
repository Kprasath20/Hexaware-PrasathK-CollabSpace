```mermaid
erDiagram
 SUPPLIERS ||--o{ PRODUCTS : supplies
 CATEGORIES ||--o{ PRODUCTS : classifies
 PRODUCTS ||--o{ STOCK : has
 WAREHOUSES ||--o{ STOCK : stores
 PRODUCTS ||--o{ REVIEWS : receives
```
3NF decomposition: supplier phone is stored once per supplier; category and warehouse names have their own keys; stock resolves the many-to-many product/warehouse relationship. Reviews are separate variable-length documents in MongoDB.
Anomalies in the original sheet: update anomaly (supplier phone repeated), insertion anomaly (cannot add supplier without a product row), deletion anomaly (deleting the last SKU can erase supplier/category facts).
