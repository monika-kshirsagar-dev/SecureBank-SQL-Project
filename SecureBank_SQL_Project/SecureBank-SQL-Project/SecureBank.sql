-- ============================================================
-- SecureBank: Digital Banking Database & Financial Analytics
-- Database: MySQL 8.0+
-- Author: [Your Name]
-- Purpose: Beginner-to-advanced SQL portfolio project
--
-- IMPORTANT:
-- This script is designed for a fresh practice database.
-- It drops the SecureBank tables if they already exist so that
-- the sample data can be loaded again from the beginning.
-- Do not run against a real banking database.
-- All names and transactions below are fictional sample data.
-- ============================================================

-- 0. CREATE AND SELECT DATABASE
CREATE DATABASE IF NOT EXISTS SecureBank;
USE SecureBank;

-- 1. RESET TABLES (child tables first because of foreign keys)
SET FOREIGN_KEY_CHECKS = 0;
DROP VIEW IF EXISTS vw_account_balances;
DROP VIEW IF EXISTS vw_monthly_transaction_summary;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS branches;
SET FOREIGN_KEY_CHECKS = 1;

-- 2. CREATE TABLES
CREATE TABLE branches (
    branch_id INT PRIMARY KEY AUTO_INCREMENT,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    state VARCHAR(60) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    phone VARCHAR(20),
    city VARCHAR(60),
    date_of_birth DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE accounts (
    account_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    account_type ENUM('Savings', 'Current', 'Salary') NOT NULL,
    balance DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    account_status ENUM('Active', 'Inactive', 'Blocked') NOT NULL DEFAULT 'Active',
    opened_on DATE NOT NULL,
    CONSTRAINT chk_account_balance CHECK (balance >= 0),
    CONSTRAINT fk_accounts_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_accounts_branch
        FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);

CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT NOT NULL,
    transaction_type ENUM('Deposit', 'Withdrawal', 'Transfer', 'Payment') NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    transaction_date DATETIME NOT NULL,
    description VARCHAR(255),
    transaction_status ENUM('Success', 'Failed', 'Pending') NOT NULL DEFAULT 'Success',
    CONSTRAINT chk_transaction_amount CHECK (amount > 0),
    CONSTRAINT fk_transactions_account
        FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);

CREATE TABLE loans (
    loan_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    loan_type ENUM('Home', 'Personal', 'Education', 'Vehicle') NOT NULL,
    loan_amount DECIMAL(12,2) NOT NULL,
    interest_rate DECIMAL(5,2) NOT NULL,
    loan_status ENUM('Approved', 'Pending', 'Rejected', 'Closed') NOT NULL,
    issued_on DATE,
    CONSTRAINT chk_loan_amount CHECK (loan_amount > 0),
    CONSTRAINT fk_loans_customer
        FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. INSERT SAMPLE DATA
INSERT INTO branches (branch_id, branch_name, city, state) VALUES
(1, 'SecureBank Pune Camp', 'Pune', 'Maharashtra'),
(2, 'SecureBank Nashik Road', 'Nashik', 'Maharashtra'),
(3, 'SecureBank Mumbai Central', 'Mumbai', 'Maharashtra');

INSERT INTO customers
(customer_id, first_name, last_name, email, phone, city, date_of_birth) VALUES
(1, 'Aarav', 'Sharma', 'aarav.sharma@example.com', '9000000001', 'Pune', '1998-04-12'),
(2, 'Priya', 'Patil', 'priya.patil@example.com', '9000000002', 'Nashik', '2000-08-21'),
(3, 'Rohan', 'Deshmukh', 'rohan.deshmukh@example.com', '9000000003', 'Mumbai', '1995-02-10'),
(4, 'Sneha', 'Kulkarni', 'sneha.kulkarni@example.com', '9000000004', 'Pune', '2001-11-05'),
(5, 'Aditya', 'Joshi', 'aditya.joshi@example.com', '9000000005', 'Nashik', '1997-06-18'),
(6, 'Meera', 'Shah', 'meera.shah@example.com', '9000000006', 'Mumbai', '1999-09-30'),
(7, 'Kabir', 'More', 'kabir.more@example.com', '9000000007', 'Pune', '1996-01-15'),
(8, 'Anaya', 'Pawar', 'anaya.pawar@example.com', '9000000008', 'Nashik', '2002-03-25');

INSERT INTO accounts
(account_id, customer_id, branch_id, account_type, balance, account_status, opened_on) VALUES
(1001, 1, 1, 'Savings', 85000.00, 'Active', '2023-01-10'),
(1002, 1, 1, 'Salary', 42000.00, 'Active', '2024-02-15'),
(1003, 2, 2, 'Savings', 62000.00, 'Active', '2022-07-12'),
(1004, 3, 3, 'Current', 150000.00, 'Active', '2021-03-20'),
(1005, 4, 1, 'Savings', 28500.00, 'Active', '2024-06-01'),
(1006, 5, 2, 'Salary', 51000.00, 'Active', '2023-09-11'),
(1007, 6, 3, 'Savings', 97000.00, 'Inactive', '2022-11-09'),
(1008, 7, 1, 'Current', 210000.00, 'Active', '2020-05-17'),
(1009, 8, 2, 'Savings', 17500.00, 'Active', '2025-01-08');

INSERT INTO transactions
(transaction_id, account_id, transaction_type, amount, transaction_date, description, transaction_status) VALUES
(1, 1001, 'Deposit', 20000.00, '2026-01-03 09:15:00', 'Monthly savings', 'Success'),
(2, 1001, 'Withdrawal', 2500.00, '2026-01-05 12:30:00', 'ATM withdrawal', 'Success'),
(3, 1002, 'Deposit', 42000.00, '2026-01-01 08:00:00', 'Salary credit', 'Success'),
(4, 1003, 'Payment', 1800.00, '2026-01-07 14:10:00', 'Utility bill', 'Success'),
(5, 1004, 'Deposit', 75000.00, '2026-01-08 10:20:00', 'Business income', 'Success'),
(6, 1004, 'Transfer', 12000.00, '2026-01-09 16:45:00', 'Vendor transfer', 'Success'),
(7, 1005, 'Withdrawal', 3000.00, '2026-01-10 11:05:00', 'Cash withdrawal', 'Success'),
(8, 1006, 'Deposit', 51000.00, '2026-01-01 08:30:00', 'Salary credit', 'Success'),
(9, 1006, 'Payment', 4500.00, '2026-01-12 19:20:00', 'Online shopping', 'Success'),
(10, 1007, 'Withdrawal', 5000.00, '2026-01-13 13:00:00', 'Cash withdrawal', 'Failed'),
(11, 1008, 'Deposit', 100000.00, '2026-01-14 09:00:00', 'Business deposit', 'Success'),
(12, 1008, 'Transfer', 25000.00, '2026-01-15 15:30:00', 'Supplier transfer', 'Success'),
(13, 1009, 'Deposit', 10000.00, '2026-01-16 10:00:00', 'Cash deposit', 'Success'),
(14, 1001, 'Payment', 1200.00, '2026-02-02 18:10:00', 'Mobile bill', 'Success'),
(15, 1003, 'Deposit', 8000.00, '2026-02-03 09:40:00', 'Monthly savings', 'Success'),
(16, 1004, 'Withdrawal', 15000.00, '2026-02-05 12:00:00', 'Office expense', 'Success'),
(17, 1005, 'Deposit', 6500.00, '2026-02-07 10:10:00', 'Cash deposit', 'Success'),
(18, 1006, 'Transfer', 7000.00, '2026-02-09 17:25:00', 'Rent transfer', 'Pending'),
(19, 1008, 'Payment', 9500.00, '2026-02-11 20:15:00', 'Equipment payment', 'Success'),
(20, 1009, 'Withdrawal', 2000.00, '2026-02-12 11:45:00', 'ATM withdrawal', 'Success'),
(21, 1001, 'Withdrawal', 60000.00, '2026-02-14 02:10:00', 'Unusually large withdrawal sample', 'Success'),
(22, 1003, 'Payment', 2200.00, '2026-02-14 02:12:00', 'Repeated payment sample', 'Success'),
(23, 1003, 'Payment', 2200.00, '2026-02-14 02:13:00', 'Repeated payment sample', 'Success');

INSERT INTO loans
(loan_id, customer_id, loan_type, loan_amount, interest_rate, loan_status, issued_on) VALUES
(501, 1, 'Home', 2500000.00, 8.50, 'Approved', '2024-04-01'),
(502, 2, 'Education', 450000.00, 9.00, 'Approved', '2025-06-15'),
(503, 3, 'Vehicle', 700000.00, 9.75, 'Pending', NULL),
(504, 4, 'Personal', 150000.00, 12.50, 'Approved', '2025-02-10'),
(505, 5, 'Home', 1800000.00, 8.25, 'Rejected', NULL),
(506, 6, 'Personal', 300000.00, 11.00, 'Closed', '2023-08-01'),
(507, 8, 'Education', 350000.00, 8.90, 'Pending', NULL);

-- 4. BASIC SQL: SELECT, WHERE, DISTINCT, ORDER BY, LIMIT
-- All customers
SELECT * FROM customers;

-- Customers from Pune
SELECT customer_id, first_name, last_name, city
FROM customers
WHERE city = 'Pune';

-- Unique customer cities
SELECT DISTINCT city FROM customers;

-- Highest account balances
SELECT account_id, balance
FROM accounts
ORDER BY balance DESC
LIMIT 5;

-- Accounts with balances in a range
SELECT *
FROM accounts
WHERE balance BETWEEN 20000 AND 100000;

-- Customers whose first name starts with A
SELECT *
FROM customers
WHERE first_name LIKE 'A%';

-- 5. JOINS
-- Customer account details
SELECT c.customer_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       a.account_id, a.account_type, a.balance,
       b.branch_name, b.city AS branch_city
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id
INNER JOIN branches b ON a.branch_id = b.branch_id
ORDER BY c.customer_id, a.account_id;

-- All customers, including those without an account
SELECT c.customer_id, c.first_name, c.last_name, a.account_id
FROM customers c
LEFT JOIN accounts a ON c.customer_id = a.customer_id
ORDER BY c.customer_id;

-- Transaction details with customer names
SELECT t.transaction_id,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       a.account_id, t.transaction_type, t.amount,
       t.transaction_date, t.transaction_status
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
JOIN customers c ON a.customer_id = c.customer_id
ORDER BY t.transaction_date;

-- 6. AGGREGATIONS AND FINANCIAL REPORTING
-- Total customers, accounts and current account balances
SELECT
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM accounts) AS total_accounts,
    (SELECT SUM(balance) FROM accounts) AS total_account_balance;

-- Total balance by account type
SELECT account_type, COUNT(*) AS number_of_accounts,
       SUM(balance) AS total_balance,
       AVG(balance) AS average_balance
FROM accounts
GROUP BY account_type
ORDER BY total_balance DESC;

-- Total successful transaction amount by transaction type
SELECT transaction_type,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_amount,
       AVG(amount) AS average_amount
FROM transactions
WHERE transaction_status = 'Success'
GROUP BY transaction_type
ORDER BY total_amount DESC;

-- Customers with more than one account
SELECT c.customer_id, c.first_name, c.last_name,
       COUNT(a.account_id) AS account_count
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING COUNT(a.account_id) > 1;

-- Branch-wise account and balance summary
SELECT b.branch_name, b.city,
       COUNT(a.account_id) AS account_count,
       SUM(a.balance) AS total_balance
FROM branches b
LEFT JOIN accounts a ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY total_balance DESC;

-- 7. DATE-BASED AND MONTHLY ANALYSIS
SELECT DATE(transaction_date) AS transaction_day,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_transaction_amount
FROM transactions
WHERE transaction_status = 'Success'
GROUP BY DATE(transaction_date)
ORDER BY transaction_day;

SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_amount
FROM transactions
WHERE transaction_status = 'Success'
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY transaction_month;

-- 8. CASE STATEMENT: CUSTOMER BALANCE SEGMENTATION
SELECT account_id, customer_id, balance,
       CASE
           WHEN balance >= 100000 THEN 'High Balance'
           WHEN balance >= 50000 THEN 'Medium Balance'
           ELSE 'Low Balance'
       END AS balance_category
FROM accounts
ORDER BY balance DESC;

-- 9. SUBQUERY: CUSTOMERS WITH ABOVE-AVERAGE ACCOUNT BALANCE
SELECT c.customer_id, c.first_name, c.last_name, a.account_id, a.balance
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
WHERE a.balance > (SELECT AVG(balance) FROM accounts)
ORDER BY a.balance DESC;

-- 10. CTE: TOTAL SUCCESSFUL TRANSACTIONS PER ACCOUNT
WITH account_activity AS (
    SELECT account_id, COUNT(*) AS successful_transaction_count,
           SUM(amount) AS successful_transaction_amount
    FROM transactions
    WHERE transaction_status = 'Success'
    GROUP BY account_id
)
SELECT a.account_id, c.first_name, c.last_name,
       COALESCE(x.successful_transaction_count, 0) AS transaction_count,
       COALESCE(x.successful_transaction_amount, 0) AS transaction_amount
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
LEFT JOIN account_activity x ON a.account_id = x.account_id
ORDER BY transaction_amount DESC;

-- 11. WINDOW FUNCTIONS: RANK ACCOUNTS BY BALANCE
SELECT account_id, customer_id, balance,
       RANK() OVER (ORDER BY balance DESC) AS balance_rank,
       DENSE_RANK() OVER (ORDER BY balance DESC) AS dense_balance_rank,
       ROW_NUMBER() OVER (ORDER BY balance DESC) AS row_num
FROM accounts;

-- Rank customers within each branch by account balance
SELECT b.branch_name, a.account_id, a.customer_id, a.balance,
       DENSE_RANK() OVER (
           PARTITION BY a.branch_id ORDER BY a.balance DESC
       ) AS branch_balance_rank
FROM accounts a
JOIN branches b ON a.branch_id = b.branch_id;

-- 12. LOAN ANALYSIS
SELECT loan_type, loan_status,
       COUNT(*) AS loan_count,
       SUM(loan_amount) AS total_loan_amount,
       AVG(interest_rate) AS average_interest_rate
FROM loans
GROUP BY loan_type, loan_status
ORDER BY loan_type, loan_status;

-- Approved loan details with customer names
SELECT l.loan_id, CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       l.loan_type, l.loan_amount, l.interest_rate, l.issued_on
FROM loans l
JOIN customers c ON l.customer_id = c.customer_id
WHERE l.loan_status = 'Approved'
ORDER BY l.loan_amount DESC;

-- 13. UNUSUAL TRANSACTION PATTERN CHECKS
-- This is a simple rule-based learning example, not a fraud verdict.
-- Flag transactions above a chosen threshold.
SELECT transaction_id, account_id, amount, transaction_date,
       CASE
           WHEN amount >= 50000 THEN 'Review: High Amount'
           ELSE 'Normal Amount'
       END AS review_flag
FROM transactions
WHERE transaction_status = 'Success'
ORDER BY amount DESC;

-- Multiple successful transactions from the same account within a short
-- time window (here: same date and within 5 minutes of one another).
SELECT t1.account_id,
       t1.transaction_id AS transaction_one,
       t2.transaction_id AS transaction_two,
       t1.transaction_date AS time_one,
       t2.transaction_date AS time_two,
       t1.amount AS amount_one,
       t2.amount AS amount_two
FROM transactions t1
JOIN transactions t2
  ON t1.account_id = t2.account_id
 AND t1.transaction_id < t2.transaction_id
 AND ABS(TIMESTAMPDIFF(SECOND, t1.transaction_date, t2.transaction_date)) <= 300
WHERE t1.transaction_status = 'Success'
  AND t2.transaction_status = 'Success'
ORDER BY t1.account_id, time_one;

-- 14. VIEWS FOR REUSABLE REPORTS
CREATE VIEW vw_account_balances AS
SELECT a.account_id, a.account_type, a.balance, a.account_status,
       CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
       b.branch_name, b.city AS branch_city
FROM accounts a
JOIN customers c ON a.customer_id = c.customer_id
JOIN branches b ON a.branch_id = b.branch_id;

CREATE VIEW vw_monthly_transaction_summary AS
SELECT DATE_FORMAT(transaction_date, '%Y-%m') AS transaction_month,
       transaction_type,
       transaction_status,
       COUNT(*) AS transaction_count,
       SUM(amount) AS total_amount
FROM transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m'),
         transaction_type, transaction_status;

SELECT * FROM vw_account_balances;
SELECT * FROM vw_monthly_transaction_summary
ORDER BY transaction_month, transaction_type;

-- 15. INDEXES: support common lookup/filter operations
CREATE INDEX idx_transactions_account_date
    ON transactions(account_id, transaction_date);
CREATE INDEX idx_transactions_status_date
    ON transactions(transaction_status, transaction_date);
CREATE INDEX idx_accounts_customer
    ON accounts(customer_id);

-- Inspect a query execution plan
EXPLAIN
SELECT *
FROM transactions
WHERE account_id = 1001
  AND transaction_date >= '2026-01-01'
  AND transaction_date < '2026-03-01';

-- 16. TRANSACTION CONTROL DEMO
-- Demonstrates COMMIT and ROLLBACK safely on a temporary change.
START TRANSACTION;
UPDATE accounts
SET balance = balance + 100
WHERE account_id = 1001;
SELECT account_id, balance
FROM accounts
WHERE account_id = 1001;
ROLLBACK;

-- Confirm rollback: original balance should be restored.
SELECT account_id, balance
FROM accounts
WHERE account_id = 1001;

-- 17. FINAL PROJECT CHECKS
SELECT 'Customers' AS table_name, COUNT(*) AS total_rows FROM customers
UNION ALL
SELECT 'Branches', COUNT(*) FROM branches
UNION ALL
SELECT 'Accounts', COUNT(*) FROM accounts
UNION ALL
SELECT 'Transactions', COUNT(*) FROM transactions
UNION ALL
SELECT 'Loans', COUNT(*) FROM loans;

-- End of SecureBank project script.
