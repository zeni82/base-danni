-- Задание 1
BEGIN ISOLATION LEVEL READ COMMITTED;

SELECT * FROM accounts WHERE id = 1 FOR UPDATE;

UPDATE accounts SET balance = 1100.00 WHERE id = 1;

COMMIT;

-- Задание 2
UPDATE accounts
SET balance = CASE id WHEN 1 THEN 1000.00 WHEN 2 THEN 2500.00 END
WHERE id IN (1, 2);

BEGIN ISOLATION LEVEL READ COMMITTED;

UPDATE accounts SET balance = balance - 500 WHERE id = 1;

UPDATE accounts SET balance = balance + 500 WHERE id = 2;

COMMIT;

SELECT * FROM accounts ORDER BY id;

SELECT SUM(balance) AS total_balance FROM accounts;
