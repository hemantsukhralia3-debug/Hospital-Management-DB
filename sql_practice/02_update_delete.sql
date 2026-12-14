-- UPDATE and DELETE
USE hospital_db;

UPDATE doctor SET salary = salary * 1.10 WHERE dept_id = 1;
UPDATE bill SET paid = TRUE WHERE bill_id = 4;

INSERT INTO patient (patient_name, dob, gender) VALUES ('Test Patient','2000-01-01','O');
DELETE FROM patient WHERE patient_name = 'Test Patient';
