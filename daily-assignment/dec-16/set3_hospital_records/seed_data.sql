-- MySQL 8.0 compatible script
-- Run after schema.sql
USE d5s3HospitalRecords_Assessment;
INSERT INTO Patients(PatientName,Address) VALUES('Anu','Coimbatore'),('Bharat','Chennai'),('Chitra','Salem'),('Dinesh','Erode'),('Ezhil','Madurai'),('Fathima','Trichy'),('Ganesh','Kochi'),('Hema','Bengaluru'),('Irfan','Tiruppur'),('Jaya','Hyderabad');
INSERT INTO Departments(DepartmentName) VALUES('Cardiology'),('Neurology'),('Orthopaedics'),('Paediatrics'),('Dermatology'),('ENT'),('Oncology'),('General'),('Dental'),('Urology');
INSERT INTO Doctors(DoctorName,DepartmentID) SELECT CONCAT('Doctor ',DepartmentID),DepartmentID FROM Departments;
INSERT INTO Visits(PatientID,DoctorID,VisitDate,Diagnosis,Prescription) SELECT PatientID,PatientID,DATE_SUB(CURDATE(),INTERVAL PatientID DAY),'Routine consultation','Follow-up if required' FROM Patients;
INSERT INTO Billing(VisitID,BillAmount) SELECT VisitID,500+VisitID*25 FROM Visits;
-- ALTER TABLE: add insurance_id, rename the table, then drop the named check constraint.
ALTER TABLE Billing ADD COLUMN insurance_id VARCHAR(30) NULL;
RENAME TABLE Billing TO PatientBilling;
ALTER TABLE PatientBilling DROP CHECK CK_Billing_Amount;
-- Demonstrate UPDATE and DELETE with WHERE, then show results.
UPDATE Patients SET Address='Coimbatore - Updated' WHERE PatientID=1;
SELECT * FROM Patients WHERE PatientID=1;
DELETE FROM PatientBilling WHERE BillID=10;
SELECT * FROM PatientBilling WHERE BillID=10;
-- Patients visited in current month.
SELECT p.PatientName,v.VisitDate,v.Diagnosis FROM Patients p JOIN Visits v ON v.PatientID=p.PatientID WHERE v.VisitDate>=DATE_FORMAT(CURDATE(),'%Y-%m-01') AND v.VisitDate<DATE_ADD(DATE_FORMAT(CURDATE(),'%Y-%m-01'),INTERVAL 1 MONTH);
-- Doctors in a department using WHERE and LIKE.
SELECT d.DoctorName,dep.DepartmentName FROM Doctors d JOIN Departments dep ON dep.DepartmentID=d.DepartmentID WHERE dep.DepartmentName LIKE '%Cardio%';
