-- Basic procedures, function, triggers, cursor (needed by phase 4)
USE hospital_db;

DELIMITER //

CREATE PROCEDURE patient_history(IN p_id INT)
BEGIN
    SELECT * FROM v_appointment_details
    WHERE appt_id IN (SELECT appt_id FROM appointment WHERE patient_id = p_id);
END //

CREATE FUNCTION medicine_cost(p_appt INT) RETURNS DECIMAL(10,2)
READS SQL DATA
BEGIN
    DECLARE total DECIMAL(10,2);
    SELECT IFNULL(SUM(pr.quantity * m.unit_price), 0) INTO total
    FROM prescription pr JOIN medicine m ON pr.medicine_id = m.medicine_id
    WHERE pr.appt_id = p_appt;
    RETURN total;
END //

CREATE TRIGGER trg_admit AFTER INSERT ON admission
FOR EACH ROW
BEGIN
    IF NEW.discharge_date IS NULL THEN
        UPDATE room SET status = 'Occupied' WHERE room_no = NEW.room_no;
    END IF;
END //

CREATE TRIGGER trg_discharge AFTER UPDATE ON admission
FOR EACH ROW
BEGIN
    IF OLD.discharge_date IS NULL AND NEW.discharge_date IS NOT NULL THEN
        UPDATE room SET status = 'Free' WHERE room_no = NEW.room_no;
    END IF;
END //

-- Cursor: walks through doctors one row at a time
CREATE PROCEDURE list_doctors()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_name VARCHAR(60);
    DECLARE name_list TEXT DEFAULT '';
    DECLARE cur CURSOR FOR SELECT doctor_name FROM doctor ORDER BY doctor_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_name;
        IF done THEN LEAVE read_loop; END IF;
        SET name_list = CONCAT(name_list, v_name, '; ');
    END LOOP;
    CLOSE cur;
    SELECT name_list AS all_doctors;
END //

DELIMITER ;

CALL patient_history(1);
CALL list_doctors();
SELECT appt_id, medicine_cost(appt_id) AS med_cost FROM appointment;

-- Test the triggers
INSERT INTO admission (patient_id, room_no, admit_date) VALUES (4,102,'2026-12-13');
SELECT * FROM room WHERE room_no = 102;     -- Occupied
UPDATE admission SET discharge_date = '2026-12-14' WHERE room_no = 102;
SELECT * FROM room WHERE room_no = 102;     -- Free
