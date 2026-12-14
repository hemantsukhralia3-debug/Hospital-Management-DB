-- Views
USE hospital_db;

CREATE VIEW v_appointment_details AS
SELECT a.appt_id, p.patient_name, d.doctor_name, dp.dept_name, a.appt_date, a.status
FROM appointment a
JOIN patient p     ON a.patient_id = p.patient_id
JOIN doctor d      ON a.doctor_id = d.doctor_id
JOIN department dp ON d.dept_id = dp.dept_id;

CREATE VIEW v_pending_bills AS
SELECT p.patient_id, p.patient_name, p.phone, SUM(b.amount) AS due_amount
FROM patient p JOIN bill b ON p.patient_id = b.patient_id
WHERE b.paid = FALSE
GROUP BY p.patient_id, p.patient_name, p.phone;

SELECT * FROM v_appointment_details;
SELECT * FROM v_pending_bills;
