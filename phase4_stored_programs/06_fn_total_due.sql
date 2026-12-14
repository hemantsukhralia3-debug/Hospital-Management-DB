-- Function 2: fn_total_due
USE hospital_db;

DROP FUNCTION IF EXISTS fn_total_due;
DELIMITER //
CREATE FUNCTION fn_total_due(p_id INT) RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE v_count INT;
    DECLARE v_due DECIMAL(10,2);

    SELECT COUNT(*) INTO v_count FROM patient WHERE patient_id = p_id;
    IF v_count = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Patient not found';
    END IF;

    SELECT IFNULL(SUM(amount), 0) INTO v_due
    FROM bill WHERE patient_id = p_id AND paid = FALSE;
    RETURN v_due;
END //
DELIMITER ;
SELECT patient_name, fn_total_due(patient_id) AS due FROM patient;
-- Error demo: remove the leading dashes and run this line alone
-- SELECT fn_total_due(99);
