-- Trigger 1: trg_check_room (BEFORE INSERT)
USE hospital_db;

DROP TRIGGER IF EXISTS trg_check_room;
DELIMITER //
CREATE TRIGGER trg_check_room BEFORE INSERT ON admission
FOR EACH ROW
BEGIN
    DECLARE v_status VARCHAR(10) DEFAULT NULL;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_status = NULL;

    SELECT status INTO v_status FROM room WHERE room_no = NEW.room_no;

    IF NEW.discharge_date IS NULL THEN
        IF v_status IS NULL THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room does not exist';
        ELSEIF v_status = 'Occupied' THEN
            SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Room is already occupied';
        END IF;
    END IF;
END //
DELIMITER ;
INSERT INTO admission (patient_id, room_no, admit_date) VALUES (6, 102, '2026-12-13');
SELECT * FROM room WHERE room_no = 102;
-- Error demo: remove the leading dashes and run this line alone
-- INSERT INTO admission (patient_id, room_no, admit_date) VALUES (7, 102, '2026-12-13');
