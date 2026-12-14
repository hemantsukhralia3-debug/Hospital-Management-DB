-- Extra data and audit table
USE hospital_db;

-- Extra unpaid bills for the demonstrations
INSERT INTO bill (patient_id, amount, bill_date, paid) VALUES
(4,1800,'2026-12-05',FALSE), (6,2200,'2026-12-08',FALSE);

-- Table used by trigger 2 to keep an audit record
DROP TABLE IF EXISTS bill_audit;
CREATE TABLE bill_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    bill_id INT, old_amount DECIMAL(10,2), new_amount DECIMAL(10,2),
    old_paid BOOLEAN, new_paid BOOLEAN,
    changed_by VARCHAR(100), changed_at DATETIME
);
