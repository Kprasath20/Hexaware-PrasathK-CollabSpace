# Set 2 – Airline Web Check-in: Blocked Dependency

## Assumptions
The brief does not include the referenced supplied story backlog or story-point estimates. The sample stories and estimates below are illustrative. Capacity is calculated from the stated six members, eight working days and 70% focus factor. Because hours per day are not specified, the calculation explicitly assumes 8 hours per person per day.

## 1. Team capacity and points
Gross capacity = 6 × 8 days × 8 hours/day = **384 hours**.
Focused capacity = 384 × 0.70 = **268.8 hours**, approximately **269 focused hours**.

Capacity is expressed in hours, not story points. Story points cannot be mathematically converted from hours without the team's historical throughput/velocity. For a planning example only, assume recent velocity is 30 points and the sprint has comparable availability; forecast **24 points** (80% of 30) to account for the eight-day sprint and dependency uncertainty. This is a cautious planning forecast, not a universal formula.

## 2. Sprint Goal and selected stories
**Sprint Goal:** Allow eligible passengers to complete secure web check-in, select an available seat, and receive a check-in confirmation, while keeping payment-dependent seat upgrades isolated until the sandbox is restored.

Selected sample stories total 24 points:
- Retrieve booking and passenger details (5)
- Validate check-in eligibility (5)
- Display seat map and select standard seat (8)
- Generate boarding pass / confirmation (6)

The seat-upgrade story is not included in the committed forecast because its required payment-gateway sandbox is unavailable.

## 3. Definition of Ready (DoR)
Each selected story has a clear user outcome, acceptance criteria, dependencies identified, test data, design/API information, and an estimate. The story can be completed within a sprint and is understood by the Developers. DoR is a team working agreement, not a formal Scrum artifact.

See `sprint_plan.csv` for story-level checks.

## 4. Impediment log and Scrum Master response
See `impediment_log.csv`. The Scrum Master makes the impediment visible, coordinates with the payment provider and internal platform team, arranges an alternative mock/stub only if it provides valid testing evidence, and escalates through the agreed service/vendor management path. The Scrum Master does not silently mark the dependent story Done or force Developers to proceed without a testable dependency.

## 5. Next-sprint refinement: top five stories
See `backlog_refinement.csv`. The oversized “Manage booking changes” story is split into smaller stories and re-estimated. The estimates are illustrative and must be confirmed by the team.

## 6. Sprint Review agenda and demonstration
See `sprint_review.md`. Demonstrations are tied to acceptance criteria and use a safe test booking. Stakeholders inspect the increment and provide feedback; the Product Backlog may then be adapted.

## 7. Distributed asynchronous stand-up
See `async_standup.md`. The async update records yesterday, today and impediments in a shared channel, with explicit owner and response deadline. It supports time-zone overlap but does not replace timely collaboration when a blocker needs discussion.
