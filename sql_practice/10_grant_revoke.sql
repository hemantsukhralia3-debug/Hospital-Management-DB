-- GRANT and REVOKE (run as root; demo password only)
USE hospital_db;

DROP USER IF EXISTS 'receptionist'@'localhost';
CREATE USER 'receptionist'@'localhost' IDENTIFIED BY 'Recep@123';
GRANT SELECT, INSERT ON hospital_db.appointment TO 'receptionist'@'localhost';
GRANT SELECT ON hospital_db.patient TO 'receptionist'@'localhost';
REVOKE INSERT ON hospital_db.appointment FROM 'receptionist'@'localhost';
