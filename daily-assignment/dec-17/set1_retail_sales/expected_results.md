Expected-result guide (based on the included seed data):
- Top products: Laptop leads; Mouse and Chair follow.
- Month-wise sales: November 2026 and December 2026 each have sales.
- Customers with more than three orders: Asha has four orders and appears in the HAVING result.
- Average basket: one average per city with at least one order.
- Unpaid orders: 102, 106 and 107 (the LEFT JOIN to Payments returns orders without a payment row).
- Customers with no orders: Esha.
- Category share: Electronics and Home/Books percentages are computed from line revenue.
- Highest-sales day: 2026-11-01 (seeded revenue is highest).
NULL note: COUNT(*) counts every row in the left-joined result; COUNT(PaymentID) skips NULL; AVG(Amount) ignores NULL values.
