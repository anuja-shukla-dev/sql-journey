USE topper_db;

-- QUESTION 1: Start a new SQL transaction.
START TRANSACTION;

-- QUESTION 2: Permanently save the changes made in a transaction.
COMMIT;

-- QUESTION 3: Undo all uncommitted changes in the current transaction.
ROLLBACK;

-- QUESTION 4: Create a checkpoint within the current transaction.
SAVEPOINT my_checkpoint;

-- QUESTION 5: Undo changes made after the specified savepoint.
ROLLBACK TO SAVEPOINT my_checkpoint;

-- QUESTION 6: Commit the remaining changes in the transaction.
COMMIT;

CREATE TABLE day07_accounts(
account_id INT PRIMARY KEY,
account_holder VARCHAR(50) NOT NULL,
balance DECIMAL(10, 2) NOT NULL
);

INSERT INTO day07_accounts
(account_id, account_holder, balance)
VALUES
(101, 'Ananya', 5000.00),
(102, 'Rahul', 3000.00);

SELECT * FROM day07_accounts;

-- QUESTION 7: Transfer ₹500 from account 101 to account 102.
START TRANSACTION;

UPDATE day07_accounts
SET balance = balance - 500
WHERE account_id = 101;

UPDATE day07_accounts
SET balance = balance + 500 
WHERE account_id =102;

COMMIT;

-- QUESTION 8: Test ROLLBACK by undoing a ₹1,000 balance update.
START TRANSACTION;

UPDATE day07_accounts
SET balance = balance + 1000
WHERE account_id = 101;

ROLLBACK;

-- QUESTION 9: Use a savepoint to undo only selected changes and commit the remaining changes.
START TRANSACTION;

UPDATE day07_accounts
SET balance = balance + 500
WHERE account_id = 101;

SAVEPOINT transfer_checkpoint;

UPDATE day07_accounts
SET balance = balance + 1000
WHERE account_id = 102;

ROLLBACK TO SAVEPOINT transfer_checkpoint;

COMMIT;

