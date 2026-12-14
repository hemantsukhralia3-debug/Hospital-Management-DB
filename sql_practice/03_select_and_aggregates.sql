-- SELECT, GROUP BY, HAVING
USE hospital_db;

SELECT * FROM patient;
SELECT DISTINCT city FROM patient;
SELECT * FROM patient WHERE city IN ('Prayagraj','Banda') AND gender = 'M';
SELECT * FROM patient WHERE patient_name LIKE 'A%';
SELECT * FROM bill WHERE amount BETWEEN 1000 AND 5000;
SELECT * FROM admission WHERE discharge_date IS NULL;
SELECT doctor_name, salary FROM doctor ORDER BY salary DESC LIMIT 3;
SELECT patient_name, TIMESTAMPDIFF(YEAR, dob, CURDATE()) AS age FROM patient;

-- Aggregate functions, GROUP BY, HAVING
SELECT COUNT(*) AS bills, SUM(amount) AS total, AVG(amount) AS average,
       MIN(amount) AS lowest, MAX(amount) AS highest
FROM bill;

SELECT dept_id, COUNT(*) AS doctors, AVG(salary) AS avg_salary
FROM doctor
GROUP BY dept_id
HAVING COUNT(*) > 1;
