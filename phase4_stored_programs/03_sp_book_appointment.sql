-- Stored Procedure 1: sp_book_appointment
USE hospital_db;

DROP PROCEDURE IF EXISTS sp_book_appointment;
DELIMITER //
CREATE PROCEDURE sp_book_appointment(
    IN p_patient INT, IN p_doctor INT, IN p_date DATE, IN p_time TIME,
    OUT p_msg VARCHAR(100))
BEGIN
    DECLARE v_count INT;
    DECLARE EXIT HANDLER FOR 1062
        SET p_msg = 'Failed: doctor is already booked at this time';
    DECLARE EXIT HANDLER FOR 1452
        SET p_msg = 'Failed: invalid doctor ID';
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
        SET p_msg = 'Failed: unexpected database error';

    SELECT COUNT(*) INTO v_count FROM patient WHERE patient_id = p_patient;

    IF v_count = 0 THEN
        SET p_msg = 'Failed: patient not found';
    ELSEIF p_date < CURDATE() THEN
        SET p_msg = 'Failed: date is in the past';
    ELSE
        INSERT INTO appointment (patient_id, doctor_id, appt_date, appt_time)
        VALUES (p_patient, p_doctor, p_date, p_time);
        SET p_msg = CONCAT('Booked. Appointment ID = ', LAST_INSERT_ID());
    END IF;
END //
DELIMITER ;
CALL sp_book_appointment(4, 1, '2027-01-10', '10:00', @msg);
SELECT @msg;
CALL sp_book_appointment(6, 1, '2027-01-10', '10:00', @msg);   -- same slot
SELECT @msg;
CALL sp_book_appointment(99, 1, '2027-01-11', '10:00', @msg);  -- no such patient
SELECT @msg;
