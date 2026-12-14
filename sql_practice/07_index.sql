-- Index
USE hospital_db;

CREATE INDEX idx_patient_name ON patient(patient_name);
SHOW INDEX FROM patient;
