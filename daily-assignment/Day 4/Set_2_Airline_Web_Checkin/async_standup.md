# Asynchronous Daily Stand-up – Distributed Team

**Team time zones:** India Standard Time (IST, UTC+5:30) and Central European Time (CET, UTC+1).  
**Posting window:** By 10:00 IST / 05:30 CET.  
**Response expectation:** Teammates acknowledge blockers during their next overlap window; urgent blockers are escalated immediately in the team channel.

## Developer – Anika (IST)
- **Yesterday:** Completed booking retrieval API and added authorization tests.
- **Today:** Integrate eligibility validation and test boundary cases.
- **Impediment:** Waiting for the latest flight-status test data. Data owner: QA.

## Developer – Lukas (CET)
- **Yesterday:** Completed seat-map UI and loading/error states.
- **Today:** Integrate seat availability API and test selection behavior.
- **Impediment:** Payment sandbox is unavailable; seat-upgrade work remains blocked. Integration Lead owns provider follow-up.

## QA – Farah (IST)
- **Yesterday:** Prepared valid and invalid booking scenarios.
- **Today:** Execute eligibility and boarding-pass regression tests.
- **Impediment:** Needs a refreshed set of test bookings; QA Lead will coordinate.

## Comparison: asynchronous vs live stand-up
| Aspect | Async written stand-up | Live stand-up |
|---|---|---|
| Time zones | Flexible; reduces scheduling burden | Requires a shared meeting time |
| Record | Persistent, searchable update | Notes must be captured separately |
| Clarification | May be delayed; thread discussion needed | Immediate questions and conversation |
| Best use | Stable progress updates across distributed hours | Complex blockers, coordination and rapid decisions |
| Risk | Updates can become stale or overlooked | Can become a status report rather than team planning |

Both formats should help Developers inspect progress toward the Sprint Goal and adapt the plan. The team should not wait for the next stand-up to raise an urgent impediment.
