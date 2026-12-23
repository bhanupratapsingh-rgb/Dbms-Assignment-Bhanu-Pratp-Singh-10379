CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT CHECK (age >= 0),
    phone VARCHAR(15)
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100)
);

CREATE TABLE Appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT REFERENCES Patient(patient_id),
    doctor_id INT REFERENCES Doctor(doctor_id),
    appointment_date DATE NOT NULL
);

CREATE TABLE Prescription (
    prescription_id INT PRIMARY KEY,
    appointment_id INT REFERENCES Appointment(appointment_id),
    medicines VARCHAR(255)
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY,
    patient_id INT REFERENCES Patient(patient_id),
    amount NUMERIC(10,2) CHECK (amount >= 0),
    payment_status VARCHAR(20)
        CHECK (payment_status IN ('Paid', 'Pending'))
);

INSERT INTO Patient VALUES
(1, 'Aman Kumar', 20, '9876543210'),
(2, 'Riya Singh', 22, '9876543211');

INSERT INTO Doctor VALUES
(1, 'Dr Sharma', 'General Medicine'),
(2, 'Dr Verma', 'Dentist');

INSERT INTO Appointment VALUES
(1, 1, 1, '2026-12-22'),
(2, 2, 2, '2026-12-23');

INSERT INTO Prescription VALUES
(1, 1, 'Medicine A'),
(2, 2, 'Medicine B');

INSERT INTO Billing VALUES
(1, 1, 500.00, 'Paid'),
(2, 2, 800.00, 'Pending');

SELECT p.patient_name, d.doctor_name,
       a.appointment_date
FROM Appointment a
JOIN Patient p ON a.patient_id = p.patient_id
JOIN Doctor d ON a.doctor_id = d.doctor_id;

SELECT * FROM Billing;