# Sprint Review – Web Check-in

## Agenda (45 minutes)
1. 0–5 min: State Sprint Goal and scope delivered.
2. 5–25 min: Demonstrate booking retrieval, eligibility validation, standard seat selection, and boarding-pass generation.
3. 25–35 min: Inspect acceptance criteria and automated test evidence.
4. 35–40 min: Discuss payment sandbox impediment and its effect on seat upgrades.
5. 40–45 min: Collect stakeholder feedback and identify Product Backlog updates.

## Demonstration script
- Open the test check-in application and load a valid test booking.
- Show passenger and flight details; verify that only the authorized passenger's booking is visible.
- Attempt an ineligible/invalid booking and show the expected safe error.
- Open the seat map, select an available standard seat, and show that an unavailable seat cannot be selected.
- Complete check-in and display the confirmation/boarding pass.
- Show test results and explain that paid seat upgrades are excluded because the payment sandbox is unavailable.

**Review principle:** Demonstrate a working increment against acceptance criteria, not slides or unfinished code. Stakeholders provide feedback; the Product Owner decides how feedback affects Product Backlog ordering.
