# Set 3 – E-Learning Platform: Scope Change Handling

## Assumptions
The assignment mentions a supplied backlog and completed-points table, but neither is included in the provided brief. The sample backlog and completion data below are clearly marked illustrative. The sprint velocity supplied by the brief is 30 points.

## 1. Sprint plan and Sprint Goal
Sample selected backlog totals exactly 30 points:
- Course catalogue browsing (5)
- Enrolment in a course (8)
- Lesson progress tracking (8)
- Quiz attempt and score display (5)
- Learner dashboard summary (4)

**Sprint Goal:** Enable learners to discover a course, enrol, continue lessons, and view their quiz progress and learning summary by the end of the sprint.

See `sprint_plan.csv`.

## 2. Certificate-download request on Day 6
The Product Owner asks for certificate download. The request is valuable but is not automatically added to the Sprint Backlog. The Product Owner and Developers discuss impact and negotiate scope while protecting the Sprint Goal.

**Possible swap:** If the certificate feature is launch-critical and sufficiently understood, the team may swap it for a lower-priority item of comparable size, such as the dashboard summary, only by agreement and after assessing remaining capacity. Otherwise it is ordered for the next sprint. Do not remove unfinished work without discussing impact.

**Must wait:** Any item that cannot be completed without undermining the Sprint Goal, has unclear acceptance criteria, or is too large/unsafe to deliver in the remaining four days should wait. A certificate feature also needs verified completion rules, identity/eligibility checks, secure file generation and download authorization.

**Protecting the Sprint Goal:** Keep the learner journey (discover → enrol → learn → see progress) intact. The Product Owner may clarify or negotiate scope; Developers decide how to do the work. If the Sprint Goal becomes obsolete, the Product Owner is the only person who can cancel the Sprint.

## 3. Blocked developer stand-up and Scrum Master follow-up
See `standup_and_blocker.md`.

## 4. Velocity with one story 80% complete
Sample completed-points table: five stories are accepted as Done for 5 + 8 + 8 + 5 = 26 points; one 5-point story is only 80% complete and not accepted as Done. Sprint velocity = **26 points**, not 30. Scrum counts only work that meets the Definition of Done. The unfinished 5-point story contributes **0** to completed velocity and returns to the Product Backlog for re-ordering; do not count 4 points for 80% completion.

## 5. Start–Stop–Continue retrospective and SMART actions
See `retrospective.md`.

## 6. Automation and Definition of Done
See `automation_and_dod.md`.
