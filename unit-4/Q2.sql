CREATE TABLE Bank_Account (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100) NOT NULL,
    balance NUMERIC(12,2) NOT NULL CHECK (balance >= 0)
);

INSERT INTO Bank_Account (account_id, account_holder, balance) VALUES
(1, 'Aman', 10000.00),
(2, 'Riya', 5000.00);

BEGIN;

UPDATE Bank_Account
SET balance = balance - 1000.00
WHERE account_id = 1
  AND balance >= 1000.00;

UPDATE Bank_Account
SET balance = balance + 1000.00
WHERE account_id = 2
  AND FOUND;

COMMIT;

SELECT * FROM Bank_Account ORDER BY account_id;

BEGIN;

UPDATE Bank_Account
SET balance = balance - 500.00
WHERE account_id = 1;

ROLLBACK;

SELECT * FROM Bank_Account ORDER BY account_id;

BEGIN;

SELECT account_id, account_holder, balance
FROM Bank_Account
WHERE account_id IN (1, 2)
ORDER BY account_id
FOR UPDATE;

UPDATE Bank_Account
SET balance = balance - 500.00
WHERE account_id = 1
  AND balance >= 500.00;

UPDATE Bank_Account
SET balance = balance + 500.00
WHERE account_id = 2;

COMMIT;

SELECT * FROM Bank_Account ORDER BY account_id;