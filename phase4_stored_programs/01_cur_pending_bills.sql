-- Cursor 1: cur_pending_bills
USE hospital_db;

DROP PROCEDURE IF EXISTS cur_pending_bills;
DELIMITER //
CREATE PROCEDURE cur_pending_bills()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_name VARCHAR(60);
    DECLARE v_amount, v_total DECIMAL(10,2) DEFAULT 0;
    DECLARE cur CURSOR FOR
        SELECT p.patient_name, b.amount
        FROM bill b JOIN patient p ON b.patient_id = p.patient_id
        WHERE b.paid = FALSE ORDER BY b.bill_id;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        DROP TEMPORARY TABLE IF EXISTS tmp_due;
        RESIGNAL;
    END;

    DROP TEMPORARY TABLE IF EXISTS tmp_due;
    CREATE TEMPORARY TABLE tmp_due (reminder VARCHAR(150));

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_name, v_amount;
        IF done THEN LEAVE read_loop; END IF;
        SET v_total = v_total + v_amount;
        INSERT INTO tmp_due VALUES (CONCAT(v_name, ' has to pay Rs. ', v_amount));
    END LOOP;
    CLOSE cur;

    SELECT * FROM tmp_due;
    SELECT v_total AS total_due;
    DROP TEMPORARY TABLE tmp_due;
END //
DELIMITER ;
CALL cur_pending_bills();
