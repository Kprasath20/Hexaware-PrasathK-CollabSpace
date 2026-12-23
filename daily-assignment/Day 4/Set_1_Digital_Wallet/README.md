# Set 1 – Digital Wallet Application: Mid-Sprint Change

## Assumptions
The assignment refers to a “supplied backlog” and a “supplied completed-points table”, but neither table is present in the provided four-page brief. To make this submission executable and complete, this solution uses clearly stated sample backlog items and a sample daily completion series. Replace these sample inputs if your trainer provides the missing tables.

## 1. Average velocity and Sprint Goal
Previous sprint velocities: 21, 24 and 23 story points.

Average velocity = (21 + 24 + 23) / 3 = **22.67**, rounded to **23 story points**.

Selected stories total 23 points:
- View wallet balance (3)
- View transaction history (5)
- Add money to wallet (8)
- Pay using wallet (7)

**Sprint Goal:** Enable customers to view their wallet balance and transaction history, add money, and complete a wallet payment, with validated transaction records and automated tests, by the end of the 10-day sprint.

## 2. Sprint tasks and estimates
See `sprint_backlog.csv`. The three selected stories are decomposed into implementable tasks with estimates. Total estimated effort is 65 hours. Estimates are planning estimates, not a commitment to individual utilization.

## 3. Day 3 stand-up
- **Asha (backend):** Yesterday completed wallet-balance API and unit tests. Today working on transaction-history API. Impediment: waiting for the final response-field confirmation from the product owner.
- **Ravi (frontend):** Yesterday completed wallet summary screen. Today integrating balance API and handling loading/error states. Impediment: backend endpoint is not yet deployed to the shared test environment.
- **Meena (QA):** Yesterday prepared balance and transaction test cases. Today executing balance API tests and preparing payment scenarios. Impediment: test wallet accounts with sufficient funds are not available.

## 4. Impediment log and mid-sprint reprioritisation
The business request is **refund-to-wallet**. The Product Owner owns ordering and prioritisation of the Product Backlog. The Developers own the Sprint Backlog and decide how to accomplish the Sprint Goal. The Scrum Team discusses the impact with the Product Owner; scope can be renegotiated without endangering the Sprint Goal.

Proposed change:
- **Add:** Refund-to-wallet story (8 points), including refund validation, wallet crediting, and audit record.
- **Remove/defer:** Defer “wallet transaction export” (5 points) and “saved payment methods” (3 points) from the next-sprint candidate backlog; do not remove committed work unilaterally. If the current Sprint Backlog must change, Product Owner and Developers negotiate a scope swap.
- **Decision:** Product Owner orders the Product Backlog; Developers forecast and manage Sprint Backlog work with the Product Owner. The Scrum Master facilitates and removes impediments, not dictate scope.

The refund feature is not automatically inserted into an active sprint. First clarify acceptance criteria, estimate it, and assess whether an equivalent amount of lower-priority scope can be removed while preserving the Sprint Goal.

## 5. Ten-day burndown
`burndown.csv` contains a sample completed-points series. Starting scope is 23 points. Remaining work is calculated as 23 minus cumulative completed points. The chart `burndown.png` compares actual remaining work with a linear ideal trend.

**Interpretation:** The sample team completes little work early, then burns down faster in the middle and finishes with zero remaining points on day 10. A flat section can indicate blocked work, large stories, or delayed integration. A burndown chart is a conversation aid; it does not prove productivity or quality.

## 6. Retrospective
**What went well**
- Wallet balance API and UI integration were completed with clear acceptance criteria.
- Developers and QA collaborated on test scenarios before the end of the sprint.
- Daily coordination surfaced environment and test-data dependencies.

**What to improve**
- Confirm API contracts before sprint execution.
- Provision stable test wallets and shared test-environment deployments earlier.
- Split large stories into smaller, independently testable increments.

**Action items**
1. Product Owner and backend lead publish and approve API contracts before Sprint Planning for the next sprint. Owner: Product Owner. Due: before next Sprint Planning.
2. QA lead creates and validates reusable wallet test accounts and test data by Sprint Day 1. Owner: QA Lead. Due: next sprint Day 1.

## 7. Definition of Done mapped to build pipeline
See `pipeline_mapping.md`. A story is Done only when code is integrated, automated checks pass, review is approved, and the change is merged to the agreed mainline branch. “Code written” or “80% complete” is not Done.
