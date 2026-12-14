-- Function 1: fn_patient_age
USE hospital_db;

DROP FUNCTION IF EXISTS fn_patient_age;
DELIMITER //
CREATE FUNCTION fn_patient_age(p_id INT) RETURNS INT
READS SQL DATA
BEGIN
    DECLARE v_dob DATE DEFAULT NULL;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_dob = NULL;

    SELECT dob INTO v_dob FROM patient WHERE patient_id = p_id;
    IF v_dob IS NULL THEN RETURN NULL; END IF;
    RETURN TIMESTAMPDIFF(YEAR, v_dob, CURDATE());
END //
DELIMITER ;
SELECT patient_name, fn_patient_age(patient_id) AS age FROM patient;
SELECT fn_patient_age(99) AS unknown_patient;
