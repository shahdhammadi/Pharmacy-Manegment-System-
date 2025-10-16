-- Drop the database if it exists
DROP DATABASE IF EXISTS pharmacy;

-- Create the database
CREATE DATABASE pharmacy;
USE pharmacy;

-- Create tables
CREATE TABLE Pharmaceutical_company (
    company_name VARCHAR(30) PRIMARY KEY,
    address VARCHAR(100),
    phone_number VARCHAR(15)
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(25),
    specialty VARCHAR(25),
    phone_number VARCHAR(15)
);

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(25),
    address VARCHAR(100),
    birth_date DATE,
    phone_number VARCHAR(15)
);

CREATE TABLE Insurances (
    insurances_id INT PRIMARY KEY,
    insurances_state VARCHAR(30),
    insurances_company VARCHAR(30),
    coverage_percentage REAL,
    phone_number VARCHAR(15),
    email VARCHAR(50)
);

CREATE TABLE Drug (
    trade_name VARCHAR(50) PRIMARY KEY,
    formula VARCHAR(30),
    quantity REAL,
    expiration_date DATE,
    company_name VARCHAR(30),
    FOREIGN KEY (company_name) REFERENCES Pharmaceutical_company(company_name)
);

CREATE TABLE Pharmacy (
    pharmacy_id INT PRIMARY KEY,
    pharmacy_name VARCHAR(25),
    address VARCHAR(100),
    phone_number VARCHAR(15)
);

CREATE TABLE Employee (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(25),
    birth_date DATE,
    phone_number VARCHAR(15),
    email VARCHAR(50),
    address VARCHAR(100),
    pharmacy_id INT,
    FOREIGN KEY (pharmacy_id) REFERENCES Pharmacy(pharmacy_id)
);

CREATE TABLE Prescribe (
    patient_id INT,
    doctor_id INT,
    trade_name VARCHAR(50),
    prescription_date DATE,
    quantity REAL,
    PRIMARY KEY (patient_id, doctor_id, trade_name, prescription_date),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (trade_name) REFERENCES Drug(trade_name)
);

CREATE TABLE Contract_phar_insur (
    pharmacy_id INT,
    insurances_id INT,
    text_contract VARCHAR(30),
    start_date DATE,
    expiry_date DATE,
    PRIMARY KEY (pharmacy_id, insurances_id, text_contract),
    FOREIGN KEY (pharmacy_id) REFERENCES Pharmacy(pharmacy_id),
    FOREIGN KEY (insurances_id) REFERENCES Insurances(insurances_id)
);

CREATE TABLE Contract_pharm_comp (
    pharmacy_id INT,
    company_name VARCHAR(30),
    text_contract VARCHAR(30),
    start_date DATE,
    expiry_date DATE,
    PRIMARY KEY (pharmacy_id, company_name, text_contract),
    FOREIGN KEY (pharmacy_id) REFERENCES Pharmacy(pharmacy_id),
    FOREIGN KEY (company_name) REFERENCES Pharmaceutical_company(company_name)
);

CREATE TABLE Doctor_Patient (
    doctor_id INT,
    patient_id INT,
    PRIMARY KEY (doctor_id, patient_id),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Sell (
    trade_name VARCHAR(50),
    pharmacy_id INT,
    price REAL,
    PRIMARY KEY (trade_name, pharmacy_id, price),
    FOREIGN KEY (trade_name) REFERENCES Drug(trade_name),
    FOREIGN KEY (pharmacy_id) REFERENCES Pharmacy(pharmacy_id)
);

-- Insert data into Pharmaceutical_company
INSERT INTO Pharmaceutical_company (company_name, address, phone_number) VALUES
('PharmaCo', '123 Pharma St, Cityville', '123-456-7890'),
('MediCorp', '456 Medi Rd, Townsville', '987-654-3210'),
('HealthPlus', '789 Health Blvd, Metropolis', '555-123-4567');

-- Insert data into Doctor
INSERT INTO Doctor (doctor_id, doctor_name, specialty, phone_number) VALUES
(1, 'Dr. John Smith', 'Cardiology', '555-1234'),
(2, 'Dr. Emily White', 'Orthopedics', '555-8765'),
(3, 'Dr. Jane Doe', 'Pediatrics', '555-5678'),
(4, 'Dr. Michael Brown', 'Dermatology', '555-4321');

-- Insert data into Patient
INSERT INTO Patient (patient_id, patient_name, address, birth_date, phone_number) VALUES
(1, 'Alice Johnson', '789 Patient Ave, Cityville', '1990-05-15', '555-8765'),
(2, 'Bob Brown', '321 Patient Blvd, Townsville', '1985-10-20', '555-4321'),
(3, 'Charlie Green', '456 Green St, Metropolis', '2000-01-01', '555-6789'),
(4, 'Diana Blue', '123 Blue Rd, Cityville', '1995-07-30', '555-3456');

-- Insert data into Insurances
INSERT INTO Insurances (insurances_id, insurances_state, insurances_company, coverage_percentage, phone_number, email) VALUES
(1, 'Active', 'HealthInsure', 80.0, '555-1111', 'contact@healthinsure.com'),
(2, 'Active', 'MediCare', 75.0, '555-2222', 'info@medicare.com'),
(3, 'Inactive', 'OldInsure', 50.0, '555-3333', 'support@oldinsure.com');

-- Insert data into Drug
INSERT INTO Drug (trade_name, formula, quantity, expiration_date, company_name) VALUES
('Aspirin', 'Acetylsalicylic Acid', 100.0, '2025-12-31', 'PharmaCo'),
('Ibuprofen', 'Ibuprofen', 200.0, '2024-06-30', 'MediCorp'),
('Amoxicillin', 'Amoxicillin', 150.0, '2023-11-15', 'HealthPlus');

-- Insert data into Pharmacy
INSERT INTO Pharmacy (pharmacy_id, pharmacy_name, address, phone_number) VALUES
(1, 'City Pharmacy', '100 Main St, Cityville', '555-0001'),
(2, 'Town Pharmacy', '200 Second St, Townsville', '555-0002');

-- Insert data into Employee
INSERT INTO Employee (employee_id, employee_name, birth_date, phone_number, email, address, pharmacy_id) VALUES
(1, 'Eve Adams', '1988-03-12', '555-1112', 'eve@pharmacy.com', '100 Main St, Cityville', 1),
(2, 'Frank White', '1992-08-25', '555-2223', 'frank@pharmacy.com', '200 Second St, Townsville', 2);

-- Insert data into Prescribe
INSERT INTO Prescribe (patient_id, doctor_id, trade_name, prescription_date, quantity) VALUES
(1, 1, 'Aspirin', '2023-01-10', 30),
(2, 2, 'Ibuprofen', '2023-02-15', 20),
(3, 3, 'Amoxicillin', '2023-03-20', 15);

-- Insert data into Contract_phar_insur
INSERT INTO Contract_phar_insur (pharmacy_id, insurances_id, text_contract, start_date, expiry_date) VALUES
(1, 1, 'Contract A', '2023-01-01', '2025-01-01'),
(2, 2, 'Contract B', '2023-02-01', '2024-02-01');

-- Insert data into Contract_pharm_comp
INSERT INTO Contract_pharm_comp (pharmacy_id, company_name, text_contract, start_date, expiry_date) VALUES
(1, 'PharmaCo', 'Contract C', '2023-01-01', '2025-01-01'),
(2, 'MediCorp', 'Contract D', '2023-02-01', '2024-02-01');

-- Insert data into Doctor_Patient
INSERT INTO Doctor_Patient (doctor_id, patient_id) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);

-- Insert data into Sell
INSERT INTO Sell (trade_name, pharmacy_id, price) VALUES
('Aspirin', 1, 5.99),
('Ibuprofen', 2, 7.49),
('Amoxicillin', 1, 12.99);


