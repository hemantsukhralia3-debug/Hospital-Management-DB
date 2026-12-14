-- Short normalization demo
USE hospital_db;

-- UNF: one column holds many values
CREATE TABLE unf_visit (
    patient_id INT, patient_name VARCHAR(60), doctor_id INT,
    doctor_name VARCHAR(60), dept_name VARCHAR(50), medicines VARCHAR(200)
);
INSERT INTO unf_visit VALUES
(1,'Ramesh Kumar',1,'Dr. Anil Sharma','Cardiology','Aspirin, Atorvastatin'),
(2,'Sunita Devi',4,'Dr. Neha Gupta','Orthopedics','Calcium, Paracetamol');

-- 1NF: atomic values. Key = (patient_id, doctor_id, medicine)
CREATE TABLE nf1_visit (
    patient_id INT, patient_name VARCHAR(60), doctor_id INT,
    doctor_name VARCHAR(60), dept_name VARCHAR(50), medicine VARCHAR(60),
    PRIMARY KEY (patient_id, doctor_id, medicine)
);
INSERT INTO nf1_visit VALUES
(1,'Ramesh Kumar',1,'Dr. Anil Sharma','Cardiology','Aspirin'),
(1,'Ramesh Kumar',1,'Dr. Anil Sharma','Cardiology','Atorvastatin'),
(2,'Sunita Devi',4,'Dr. Neha Gupta','Orthopedics','Calcium'),
(2,'Sunita Devi',4,'Dr. Neha Gupta','Orthopedics','Paracetamol');

-- 2NF: remove partial dependencies (on only part of the key)
CREATE TABLE nf2_patient AS SELECT DISTINCT patient_id, patient_name FROM nf1_visit;
CREATE TABLE nf2_doctor  AS SELECT DISTINCT doctor_id, doctor_name, dept_name FROM nf1_visit;
CREATE TABLE nf2_visit   AS SELECT patient_id, doctor_id, medicine FROM nf1_visit;

-- 3NF: remove transitive dependency (doctor_id -> dept_id -> dept_name)
CREATE TABLE nf3_department (dept_id INT AUTO_INCREMENT PRIMARY KEY, dept_name VARCHAR(50));
INSERT INTO nf3_department (dept_name) SELECT DISTINCT dept_name FROM nf2_doctor;
CREATE TABLE nf3_doctor AS
SELECT d.doctor_id, d.doctor_name, dp.dept_id
FROM nf2_doctor d JOIN nf3_department dp ON d.dept_name = dp.dept_name;

-- BCNF: every determinant must be a candidate key.
-- Rules: a counsellor handles only ONE department; a patient has one counsellor per department.
-- Table (patient_id, dept_id, counsellor_id) has counsellor_id -> dept_id,
-- but counsellor_id is not a key. So split it:
CREATE TABLE bcnf_counsellor (counsellor_id INT PRIMARY KEY, dept_id INT NOT NULL);
CREATE TABLE bcnf_patient_counsellor (
    patient_id INT, counsellor_id INT,
    PRIMARY KEY (patient_id, counsellor_id),
    FOREIGN KEY (counsellor_id) REFERENCES bcnf_counsellor(counsellor_id)
);

-- Lossless join check: should give back the 4 rows of nf1_visit
SELECT p.patient_name, d.doctor_name, dp.dept_name, v.medicine
FROM nf2_visit v
JOIN nf2_patient p     ON v.patient_id = p.patient_id
JOIN nf3_doctor d      ON v.doctor_id = d.doctor_id
JOIN nf3_department dp ON d.dept_id = dp.dept_id;
