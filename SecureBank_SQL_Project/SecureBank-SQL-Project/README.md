# SecureBank – Digital Banking Database & Financial Analytics System

## Project overview
SecureBank is a beginner-to-advanced SQL portfolio project built with MySQL 8.0+. It models a fictional digital bank and demonstrates database design, relational tables, sample data, SQL querying, financial reporting, simple transaction-pattern checks, views, indexes, and transaction control.

**Important:** This is an educational portfolio project using fictional sample data. It is not a real banking platform, and its rule-based transaction flags are not a fraud-detection system.

## Tools
- MySQL Server 8.0+
- MySQL Workbench
- GitHub

## Database tables
1. `branches` – bank branch details
2. `customers` – customer details
3. `accounts` – customer accounts and balances
4. `transactions` – deposits, withdrawals, transfers, and payments
5. `loans` – loan applications and statuses

## SQL concepts demonstrated
- Database and table creation
- Primary keys, foreign keys, constraints, and data types
- INSERT, SELECT, WHERE, DISTINCT, ORDER BY, LIMIT, LIKE, BETWEEN
- INNER JOIN and LEFT JOIN
- COUNT, SUM, AVG, MIN, MAX, GROUP BY, HAVING
- Date-based and monthly reports
- CASE statements and subqueries
- Common Table Expressions (CTEs)
- Window functions: RANK, DENSE_RANK, ROW_NUMBER
- Views and indexes
- EXPLAIN
- Transactions: START TRANSACTION, UPDATE, ROLLBACK

## How to run
1. Install MySQL Server 8.0+ and MySQL Workbench.
2. Open MySQL Workbench and connect to your local server.
3. Open `SecureBank.sql`.
4. Read the warning at the top: rerunning the script drops and recreates the project's tables.
5. Execute the complete script using the lightning icon.
6. In the Schemas panel, refresh and expand `SecureBank`.
7. Review the result grids produced by the reporting queries.

## Suggested GitHub repository structure
```text
SecureBank-SQL-Project/
├── SecureBank.sql
└── README.md
```

## Portfolio description
Designed a relational banking database in MySQL to manage customers, branches, accounts, transactions, and loans. Implemented SQL queries using joins, aggregations, subqueries, CTEs, and window functions to analyze account balances, branch performance, monthly transaction activity, and loan portfolios. Created reusable reporting views, indexes, and basic rule-based transaction review queries.

## Future improvements
- Add a Power BI dashboard connected to exported query results.
- Add more realistic synthetic records.
- Add stored procedures and triggers.
- Add automated data-quality checks.
- Improve transaction monitoring with documented business rules.

## Data and safety note
All people, email addresses, phone numbers, account IDs, and financial amounts in this project are fictional. Do not use real customer or banking information.
