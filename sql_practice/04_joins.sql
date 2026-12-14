-- Joins
USE hospital_db;

-- INNER JOIN (3 tables)
SELECT a.appt_id, p.patient_name, d.doctor_name, a.appt_date, a.status
FROM appointment a
INNER JOIN patient p ON a.patient_id = p.patient_id
INNER JOIN doctor d  ON a.doctor_id  = d.doctor_id;

-- LEFT JOIN: all patients, even without appointments
SELECT p.patient_name, a.appt_date
FROM patient p LEFT JOIN appointment a ON p.patient_id = a.patient_id;

-- RIGHT JOIN: all departments, even without doctors
SELECT d.doctor_name, dp.dept_name
FROM doctor d RIGHT JOIN department dp ON d.dept_id = dp.dept_id;

-- FULL OUTER JOIN (MySQL has none, so UNION a LEFT and a RIGHT join)
SELECT p.patient_name, b.amount FROM patient p LEFT JOIN bill b ON p.patient_id = b.patient_id
UNION
SELECT p.patient_name, b.amount FROM patient p RIGHT JOIN bill b ON p.patient_id = b.patient_id;

-- CROSS JOIN: every combination
SELECT dp.dept_name, r.room_type FROM department dp CROSS JOIN room r;

-- SELF JOIN: each doctor with their senior
SELECT j.doctor_name AS junior, s.doctor_name AS senior
FROM doctor j JOIN doctor s ON j.senior_id = s.doctor_id;

-- NATURAL JOIN: matches columns having the same name (patient_id)
SELECT patient_name, amount FROM patient NATURAL JOIN bill;
