-- Subqueries and set operations
USE hospital_db;

-- Doctors earning above the average
SELECT doctor_name, salary FROM doctor
WHERE salary > (SELECT AVG(salary) FROM doctor);

-- Patients who never had an appointment
SELECT patient_name FROM patient p
WHERE NOT EXISTS (SELECT 1 FROM appointment a WHERE a.patient_id = p.patient_id);

-- Correlated subquery: highest paid doctor in each department
SELECT doctor_name, dept_id, salary FROM doctor d
WHERE salary = (SELECT MAX(salary) FROM doctor x WHERE x.dept_id = d.dept_id);

-- UNION and UNION ALL
SELECT patient_name AS person FROM patient
UNION
SELECT doctor_name FROM doctor;

SELECT city FROM patient
UNION ALL
SELECT 'Lucknow';

-- INTERSECT equivalent: patients with both an appointment and an admission
SELECT patient_name FROM patient
WHERE patient_id IN (SELECT patient_id FROM appointment)
  AND patient_id IN (SELECT patient_id FROM admission);

-- MINUS / EXCEPT equivalent: appointment but never admitted
SELECT patient_name FROM patient
WHERE patient_id IN (SELECT patient_id FROM appointment)
  AND patient_id NOT IN (SELECT patient_id FROM admission);
