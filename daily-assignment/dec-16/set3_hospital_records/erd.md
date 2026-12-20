```mermaid
erDiagram
 PATIENTS ||--o{ VISITS : attends
 DOCTORS ||--o{ VISITS : handles
 DEPARTMENTS ||--o{ DOCTORS : employs
 VISITS ||--|| BILLING : generates
```
Decomposition: patient address depends only on PatientID; doctor name and department association depend on DoctorID; visit diagnosis/prescription depend on VisitID; bill amount and insurance identifier depend on BillID/VisitID. Assumptions: one doctor belongs to one department; each visit has one bill; clinical notes may contain optional, evolving fields and are stored as MongoDB documents.
