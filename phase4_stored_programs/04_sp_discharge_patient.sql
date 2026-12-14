-- Stored Procedure 2: sp_discharge_patient
USE hospital_db;

DROP PROCEDURE IF EXISTS sp_discharge_patient;
DELIMITER //
CREATE PROCEDURE sp_discharge_patient(
    IN p_admission INT, IN p_date DATE, OUT p_amount DECIMAL(10,2))
BEGIN
    DECLARE v_patient INT DEFAULT NULL;
    DECLARE v_admit DATE;
    DECLARE v_rate DECIMAL(8,2);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_patient = NULL;

    START TRANSACTION;
    SELECT a.patient_id, a.admit_date, r.charge_per_day
      INTO v_patient, v_admit, v_rate
    FROM admission a JOIN room r ON a.room_no = r.room_no
    WHERE a.admission_id = p_admission AND a.discharge_date IS NULL
    FOR UPDATE;

    IF v_patient IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'No active admission with this ID';
    END IF;
    IF p_date IS NULL OR p_date < v_admit THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Invalid discharge date';
    END IF;

    SET p_amount = GREATEST(DATEDIFF(p_date, v_admit), 1) * v_rate;
    UPDATE admission SET discharge_date = p_date WHERE admission_id = p_admission;
    INSERT INTO bill (patient_id, amount, bill_date) VALUES (v_patient, p_amount, p_date);
    COMMIT;
END //
DELIMITER ;
CALL sp_discharge_patient(2, '2026-12-13', @amt);
SELECT @amt AS room_bill;
-- Error demo: remove the leading dashes and run this line alone
-- CALL sp_discharge_patient(2, '2026-12-13', @amt);  -- already discharged
