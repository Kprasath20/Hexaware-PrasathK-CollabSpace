Expected result descriptions:
1. Policies with EndDate within the next 30 days (relative to execution date).
2. One row per product with sum of policy premiums.
3. Customers with multiple active policies (Asha in the sample).
4. Claim count divided by policy count per product; NULLIF prevents divide-by-zero.
5. Policies with no matching claim.
6. Average premium grouped into Under 30, 30–49, and 50+ age bands.
7. Policy count by start year/month.
8. Top agents by total premium.
The MongoDB pipelines return counts by claim status, mean days from claim to settlement for settled claims, and the three most frequent damage categories.
