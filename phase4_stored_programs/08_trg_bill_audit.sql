-- Trigger 2: trg_bill_audit (BEFORE UPDATE)
USE hospital_db;

DROP TRIGGER IF EXISTS trg_bill_audit;
DELIMITER //
CREATE TRIGGER trg_bill_audit BEFORE UPDATE ON bill
FOR EACH ROW
BEGIN
    IF NEW.amount <= 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Bill amount must be positive';
    END IF;
    IF OLD.paid = TRUE AND NEW.paid = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A paid bill cannot be marked unpaid';
    END IF;

    INSERT INTO bill_audit
        (bill_id, old_amount, new_amount, old_paid, new_paid, changed_by, changed_at)
    VALUES
        (OLD.bill_id, OLD.amount, NEW.amount, OLD.paid, NEW.paid, USER(), NOW());
END //
DELIMITER ;
UPDATE bill SET paid = TRUE WHERE bill_id = 8;
UPDATE bill SET amount = 1600 WHERE bill_id = 7;
SELECT * FROM bill_audit;
-- Error demo: remove the leading dashes and run this line alone
-- UPDATE bill SET amount = -50 WHERE bill_id = 7;
