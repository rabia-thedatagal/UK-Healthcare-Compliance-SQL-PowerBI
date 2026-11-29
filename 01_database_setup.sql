CREATE DATABASE uk_locum_compliance;
USE uk_locum_compliance;

-- 1. Clinicians Table
CREATE TABLE clinicians (
    clinician_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    role_type VARCHAR(50),
    specialty VARCHAR(50),
    nhs_trust VARCHAR(100),
    hourly_rate_gbp DECIMAL(6,2),
    onboarding_start_date DATE,
    onboarding_complete_date DATE
);

-- 2. Compliance Documents Table
CREATE TABLE compliance_docs (
    doc_id INT PRIMARY KEY,
    clinician_id INT,
    doc_type VARCHAR(50),
    verification_status VARCHAR(30),
    expiry_date DATE,
    FOREIGN KEY (clinician_id) REFERENCES clinicians(clinician_id)
);

-- 3. Shift Placements Table
CREATE TABLE shift_placements (
    shift_id INT PRIMARY KEY,
    clinician_id INT,
    shift_date DATE,
    shift_hours INT,
    shift_status VARCHAR(30),
    block_reason VARCHAR(100),
    FOREIGN KEY (clinician_id) REFERENCES clinicians(clinician_id)
);

-- Insert Clinicians Data
INSERT INTO clinicians VALUES
(101, 'Dr. Sarah Jenkins', 'Locum Doctor', 'Emergency Medicine', 'Barts Health NHS Trust', 85.00, '2026-09-01', '2026-09-12'),
(102, 'Nurse David Okafor', 'Agency Nurse', 'ICU / Critical Care', 'Manchester University NHS', 48.00, '2026-09-05', '2026-09-25'),
(103, 'Dr. Amir Patel', 'Locum Doctor', 'General Surgery', 'Guys and St Thomas NHS', 95.00, '2026-09-10', '2026-09-18'),
(104, 'Nurse Claire Bennett', 'Agency Nurse', 'Paediatrics', 'Leeds Teaching Hospitals', 45.00, '2026-09-15', '2026-10-08'),
(105, 'Dr. Hannah Wright', 'Locum Doctor', 'Psychiatry', 'King’s College Hospital NHS', 90.00, '2026-10-01', '2026-10-10'),
(106, 'Nurse Tariq Mahmood', 'Agency Nurse', 'A&E / Trauma', 'University Hospitals Birmingham', 50.00, '2026-10-03', '2026-10-29'),
(107, 'Dr. Elena Rostova', 'Locum Doctor', 'Anaesthetics', 'Oxford University Hospitals', 100.00, '2026-10-10', '2026-10-19'),
(108, 'Nurse Grace Mensah', 'Agency Nurse', 'Oncology', 'Royal Free London NHS', 46.00, '2026-10-12', NULL);

-- Insert Compliance Documents Data (Reference Date: Nov 26, 2026)
INSERT INTO compliance_docs VALUES
(1, 101, 'Enhanced DBS', 'Verified', '2027-06-15'),
(2, 101, 'Right to Work', 'Verified', '2028-01-20'),
(3, 101, 'GMC Registration', 'Verified', '2027-09-01'),
(4, 102, 'Enhanced DBS', 'Expiring Soon', '2026-12-10'),
(5, 102, 'Right to Work', 'Verified', '2027-08-15'),
(6, 102, 'NMC Pin', 'Verified', '2027-05-01'),
(7, 103, 'Enhanced DBS', 'Verified', '2027-03-11'),
(8, 103, 'Right to Work', 'Expired', '2026-11-15'),
(9, 103, 'GMC Registration', 'Verified', '2027-10-10'),
(10, 104, 'Enhanced DBS', 'Verified', '2027-04-22'),
(11, 104, 'Right to Work', 'Expiring Soon', '2026-12-18'),
(12, 104, 'NMC Pin', 'Verified', '2027-07-30'),
(13, 105, 'Enhanced DBS', 'Verified', '2027-11-01'),
(14, 105, 'Right to Work', 'Verified', '2028-04-12'),
(15, 106, 'Enhanced DBS', 'Expired', '2026-11-01'),
(16, 106, 'NMC Pin', 'Verified', '2027-06-30'),
(17, 107, 'Enhanced DBS', 'Verified', '2027-08-19'),
(18, 107, 'GMC Registration', 'Expiring Soon', '2026-12-05'),
(19, 108, 'Enhanced DBS', 'Pending', NULL),
(20, 108, 'Right to Work', 'Pending', NULL);

-- Insert Shift Placements Data
INSERT INTO shift_placements VALUES
(5001, 101, '2026-11-10', 12, 'Completed', NULL),
(5002, 101, '2026-11-18', 12, 'Completed', NULL),
(5003, 102, '2026-11-20', 12, 'Completed', NULL),
(5004, 102, '2026-12-12', 12, 'At Risk', 'DBS Expiring Prior to Shift'),
(5005, 103, '2026-11-12', 10, 'Completed', NULL),
(5006, 103, '2026-11-22', 10, 'Blocked', 'Expired Right to Work'),
(5007, 103, '2026-11-25', 10, 'Blocked', 'Expired Right to Work'),
(5008, 104, '2026-11-14', 12, 'Completed', NULL),
(5009, 104, '2026-12-20', 12, 'At Risk', 'Right to Work Expiring'),
(5010, 105, '2026-11-16', 8, 'Completed', NULL),
(5011, 106, '2026-11-05', 12, 'Blocked', 'Expired Enhanced DBS'),
(5012, 106, '2026-11-19', 12, 'Blocked', 'Expired Enhanced DBS'),
(5013, 107, '2026-11-21', 10, 'Completed', NULL),
(5014, 107, '2026-12-08', 10, 'At Risk', 'GMC Renewal Due'),
(5015, 108, '2026-11-24', 12, 'Blocked', 'Onboarding Incomplete');


