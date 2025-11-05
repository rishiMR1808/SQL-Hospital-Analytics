-- 1️⃣ Total Patients
SELECT COUNT(PatientID) AS Total_Patients FROM #Patients;

-- 2️⃣ Patients by City
SELECT City, COUNT(*) AS Total_Patients_By_City FROM #Patients GROUP BY City;

-- 3️⃣ Doctor Workload (Appointments per Doctor)
SELECT d.Name, d.Department, COUNT(a.AppointmentID) AS Total_Appointments
FROM #Doctors AS d
LEFT JOIN #Appointments AS a ON d.DoctorID = a.DoctorID
GROUP BY d.Name, d.Department;

-- 4️⃣ Revenue by Month
SELECT YEAR(BillDate) AS Year, MONTH(BillDate) AS Month, SUM(Amount) AS Revenue
FROM #Billing
GROUP BY YEAR(BillDate), MONTH(BillDate)
ORDER BY Year, Month;

-- 5️⃣ Top 5 Patients by Billing
SELECT TOP 5 p.Name, p.City, SUM(b.Amount) AS Total_Billing
FROM #Billing AS b
LEFT JOIN #Patients AS p ON b.PatientID = p.PatientID
GROUP BY p.Name, p.City
ORDER BY Total_Billing DESC;

-- 6️⃣ Pending Payments
SELECT p.Name, b.Amount, b.PaymentStatus
FROM #Billing AS b
LEFT JOIN #Patients AS p ON b.PatientID = p.PatientID
WHERE b.PaymentStatus = 'Pending';

-- 7️⃣ Average Billing per Patient
SELECT p.Name, ROUND(AVG(b.Amount),2) AS Average_Bill, SUM(b.Amount) AS Total_Amount
FROM #Billing AS b
LEFT JOIN #Patients AS p ON b.PatientID = p.PatientID
GROUP BY p.Name;

-- 8️⃣ Appointments per Doctor (Average)
WITH Count_Patient AS (
    SELECT d.Name, COUNT(a.AppointmentID) AS Count_Patients
    FROM #Doctors AS d
    LEFT JOIN #Appointments AS a ON d.DoctorID = a.DoctorID
    GROUP BY d.Name
)
SELECT Name, AVG(Count_Patients*1.0) AS Average_Appointments
FROM Count_Patient
GROUP BY Name;

-- 9️⃣ Percentage of Bills Covered by Insurance vs Paid
SELECT PaymentStatus,
       COUNT(*) AS Number_Of_Bills,
       SUM(Amount) AS Total_Amount,
       ROUND(SUM(Amount)*100.0/(SELECT SUM(Amount) FROM #Billing),2) AS Percentage
FROM #Billing
WHERE PaymentStatus IN ('Paid','Insurance')
GROUP BY PaymentStatus;

-- 🔟 Patient Length of Stay
SELECT PatientID, Name, City,
       DATEDIFF(DAY, AdmissionDate, GETDATE()) AS Length_Of_Stay
FROM #Patients;
