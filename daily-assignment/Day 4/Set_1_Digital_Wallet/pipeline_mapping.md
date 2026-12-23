# Definition of Done → Build Pipeline

| DoD requirement | Pipeline stage | Evidence / gate |
|---|---|---|
| Code compiles and dependencies resolve | Build | Reproducible build completes successfully |
| Unit and integration tests pass | Test | Automated test suite passes; failures block pipeline |
| Static analysis and linting pass | Test / quality gate | No agreed critical findings; style checks pass |
| Code is reviewed by another developer | Review | Approved pull request; comments resolved |
| Security-sensitive changes are checked | Test / review | Dependency and secret scans pass; authorization tests pass |
| Change is integrated into mainline | Merge | Protected-branch checks pass and merge is recorded |
| Acceptance criteria and documentation are satisfied | Review / merge | Product acceptance evidence and relevant docs linked |

**Flow:** Commit / Pull Request → Build → Automated Tests + Lint / Security Checks → Peer Review → Merge.

The pipeline provides repeatable evidence for the Definition of Done. A failed mandatory gate means the item remains not Done. Deployment to production is separate unless the team's Definition of Done explicitly includes it.
