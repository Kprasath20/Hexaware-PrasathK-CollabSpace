# How Automation Supports the Definition of Done

- **Unit tests** verify individual functions and business rules, such as course eligibility, progress calculations and certificate authorization. They provide fast feedback and help prevent regressions.
- **Linting and static analysis** enforce agreed coding standards and identify common defects before review. A failed mandatory quality check blocks completion.
- **Build pipeline** runs reproducible builds, unit/integration tests, linting and relevant security/dependency checks on each pull request. It produces visible evidence that the increment satisfies the team's quality gates.
- **Peer review and merge controls** ensure changes are understood, reviewed and integrated safely.

Automation does not replace acceptance criteria, product validation, security judgment or human code review. A story is Done only when every item in the team's Definition of Done is satisfied; partial completion (including 80%) is not counted as completed story points.
