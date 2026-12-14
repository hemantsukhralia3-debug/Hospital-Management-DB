-- Cursor 2: cur_salary_revision
USE hospital_db;

DROP PROCEDURE IF EXISTS cur_salary_revision;
DELIMITER //
CREATE PROCEDURE cur_salary_revision()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_id INT;
    DECLARE v_salary DECIMAL(10,2);
    DECLARE v_percent INT;
    DECLARE cur CURSOR FOR SELECT doctor_id, salary FROM doctor;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_id, v_salary;
        IF done THEN LEAVE read_loop; END IF;
        IF v_salary < 150000 THEN SET v_percent = 10;
        ELSE SET v_percent = 5;
        END IF;
        UPDATE doctor SET salary = salary + salary * v_percent / 100
        WHERE doctor_id = v_id;
    END LOOP;
    CLOSE cur;
    COMMIT;

    SELECT doctor_name, salary AS revised_salary FROM doctor ORDER BY doctor_id;
END //
DELIMITER ;
CALL cur_salary_revision();
