-- JOINs, lossless check, constraint demos
USE hospital_nf;

-- Tables created
SHOW TABLES;

-- Structure of a table
DESCRIBE appointment;

-- Records in department
SELECT * FROM department;

-- Records in doctor
SELECT * FROM doctor;

-- Records in patient
SELECT * FROM patient;

-- Records in appointment
SELECT * FROM appointment;

-- Records in medicine
SELECT * FROM medicine;

-- Records in prescription
SELECT * FROM prescription;

-- Records in room_type
SELECT * FROM room_type;

-- Records in room
SELECT * FROM room;

-- Records in admission
SELECT * FROM admission;

-- Records in bill
SELECT * FROM bill;

-- Records in key_link
SELECT * FROM key_link;

-- JOIN: appointments with patient and doctor
SELECT a.appt_id, p.patient_name, d.doctor_name, dp.dept_name
FROM appointment a
JOIN patient p ON a.patient_id = p.patient_id
JOIN doctor d ON a.doctor_id = d.doctor_id
JOIN department dp ON d.dept_id = dp.dept_id
ORDER BY a.appt_id;

-- JOIN: admissions with room charge
SELECT p.patient_name, r.room_no, r.room_type, rt.charge_per_day
FROM admission ad
JOIN patient p ON ad.patient_id = p.patient_id
JOIN room r ON ad.room_no = r.room_no
JOIN room_type rt ON r.room_type = rt.room_type;

-- Lossless check (both differences must be 0)
SELECT
 (SELECT COUNT(*) FROM (SELECT * FROM combined EXCEPT SELECT * FROM rejoined) x) AS missing_rows,
 (SELECT COUNT(*) FROM (SELECT * FROM rejoined EXCEPT SELECT * FROM combined) y) AS extra_rows;

-- Duplicate primary key is rejected (remove the dashes to try it)
-- INSERT INTO department VALUES (1,'Test',1);
-- Invalid foreign key is rejected (remove the dashes to try it)
-- INSERT INTO bill VALUES (9,99,500,'2026-12-14',FALSE);
