-- COMMIT, ROLLBACK, SAVEPOINT
USE hospital_db;

START TRANSACTION;
UPDATE bill SET paid = TRUE WHERE bill_id = 5;
SAVEPOINT after_payment;
DELETE FROM bill WHERE bill_id = 6;
ROLLBACK TO after_payment;      -- undoes only the delete
COMMIT;                         -- keeps the payment
