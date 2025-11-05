USE tempdb;

-- Patients Table
CREATE TABLE #Patients (
    PatientID INT PRIMARY KEY,
    Name VARCHAR(100),
    Gender VARCHAR(10),
    Age INT,
    City VARCHAR(50),
    AdmissionDate DATE
);

-- Doctors Table
CREATE TABLE #Doctors (
    DoctorID INT PRIMARY KEY,
    Name VARCHAR(100),
    Specialty VARCHAR(50),
    Department VARCHAR(50),
    JoinDate DATE
);

-- Appointments Table
CREATE TABLE #Appointments (
    AppointmentID INT PRIMARY KEY,
    PatientID INT,
    DoctorID INT,
    AppointmentDate DATE,
    Diagnosis VARCHAR(200),
    FOREIGN KEY (PatientID) REFERENCES #Patients(PatientID),
    FOREIGN KEY (DoctorID) REFERENCES #Doctors(DoctorID)
);

-- Billing Table
CREATE TABLE #Billing (
    BillID INT PRIMARY KEY,
    PatientID INT,
    BillDate DATE,
    Amount DECIMAL(12,2),
    PaymentStatus VARCHAR(20),
    FOREIGN KEY (PatientID) REFERENCES #Patients(PatientID)
);

-- Insert Data for Patients
INSERT INTO #Patients (PatientID, Name, Gender, Age, City, AdmissionDate)
VALUES
(1, 'Rohan Sharma', 'Male', 32, 'Mumbai', '2025-01-10'),
(2, 'Sneha Kapoor', 'Female', 27, 'Delhi', '2025-02-15'),
(3, 'Amit Verma', 'Male', 45, 'Bangalore', '2025-03-20'),
(4, 'Priya Singh', 'Female', 38, 'Chennai', '2025-01-25'),
(5, 'Vikram Patel', 'Male', 50, 'Mumbai', '2025-04-05'),
(6, 'Neha Mehra', 'Female', 29, 'Delhi', '2025-02-28'),
(7, 'Rakesh Jain', 'Male', 60, 'Bangalore', '2025-03-15'),
(8, 'Anjali Reddy', 'Female', 35, 'Hyderabad', '2025-04-10'),
(9, 'Suresh Kumar', 'Male', 42, 'Chennai', '2025-05-01'),
(10, 'Kavita Sharma', 'Female', 31, 'Mumbai', '2025-05-05');

-- Insert Data for Doctors
INSERT INTO #Doctors (DoctorID, Name, Specialty, Department, JoinDate)
VALUES
(1, 'Dr. Rajesh Gupta', 'Cardiology', 'Heart', '2020-05-10'),
(2, 'Dr. Anjali Mehta', 'Neurology', 'Brain', '2018-11-15'),
(3, 'Dr. Sunil Reddy', 'Orthopedics', 'Bone', '2019-07-20'),
(4, 'Dr. Pooja Sharma', 'Dermatology', 'Skin', '2021-03-01'),
(5, 'Dr. Amit Khanna', 'Pediatrics', 'Child Care', '2022-01-10');

-- Insert Data for Appointments
INSERT INTO #Appointments (AppointmentID, PatientID, DoctorID, AppointmentDate, Diagnosis)
VALUES
(1, 1, 1, '2025-01-12', 'Hypertension'),
(2, 2, 2, '2025-02-18', 'Migraine'),
(3, 3, 3, '2025-03-22', 'Fracture'),
(4, 4, 4, '2025-01-28', 'Acne'),
(5, 5, 1, '2025-04-08', 'Heart Checkup'),
(6, 6, 5, '2025-03-01', 'Fever & Cough'),
(7, 7, 3, '2025-03-18', 'Joint Pain'),
(8, 8, 4, '2025-04-12', 'Rash'),
(9, 9, 2, '2025-05-03', 'Headache'),
(10, 10, 1, '2025-05-06', 'Chest Pain');

-- Insert Data for Billing
INSERT INTO #Billing (BillID, PatientID, BillDate, Amount, PaymentStatus)
VALUES
(1, 1, '2025-01-15', 5000, 'Paid'),
(2, 2, '2025-02-20', 3000, 'Pending'),
(3, 3, '2025-03-25', 7000, 'Insurance'),
(4, 4, '2025-01-30', 2000, 'Paid'),
(5, 5, '2025-04-10', 6000, 'Pending'),
(6, 6, '2025-03-05', 3500, 'Insurance'),
(7, 7, '2025-03-20', 8000, 'Paid'),
(8, 8, '2025-04-15', 2500, 'Pending'),
(9, 9, '2025-05-05', 4000, 'Paid'),
(10, 10, '2025-05-10', 4500, 'Insurance');
