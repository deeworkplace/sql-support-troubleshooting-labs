
# SQL Fundamentals for Technical Support

## Project Overview

This project documents foundational SQL practice focused on skills used in technical support and application troubleshooting.

Using fictional customer, order, and payment datasets, I practiced writing SQL queries to retrieve records, investigate transaction issues, identify duplicate information, and analyze related data across multiple tables.

The exercises demonstrate how SQL can be used to investigate data-related issues and support troubleshooting in an application support environment.

## Skills Practiced

- SQL query writing using SELECT and FROM
- Filtering records using WHERE, AND, OR, and LIKE
- Sorting results using ORDER BY
- Aggregate functions such as COUNT and AVG
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Subqueries
- Duplicate record detection
- NULL handling
- CASE statements
- Multi-table data investigation

## Repository Structure

```text
sql-support-troubleshooting-labs/
│
├── README.md
│
├── exercises/
│   ├── 01-basic-queries.sql
│   ├── 02-filtering-and-sorting.sql
│   ├── 03-joins.sql
│   ├── 04-aggregation-and-grouping.sql
│   ├── 05-subqueries.sql
│   ├── 06-null-and-case.sql
│   └── 07-support-troubleshooting.sql
│
└── screenshots/
    └── README.md
```

## Exercise Breakdown

| File | Topics Covered |
|---|---|
| 01-basic-queries.sql | SELECT, FROM, WHERE |
| 02-filtering-and-sorting.sql | AND, OR, LIKE, ORDER BY, COUNT |
| 03-joins.sql | INNER JOIN, LEFT JOIN, multiple-table joins |
| 04-aggregation-and-grouping.sql | COUNT, GROUP BY, HAVING |
| 05-subqueries.sql | Subqueries and AVG |
| 06-null-and-case.sql | NULL handling and CASE statements |
| 07-support-troubleshooting.sql | Duplicate detection and support scenarios |

## Sample Database Structure

The exercises use three fictional tables.

| Table | Columns | Description |
|---|---|---|
| Customers | CustomerID, Name, Email | Customer information |
| Orders | OrderID, CustomerID, Amount, Status | Order and transaction information |
| Payments | PaymentID, OrderID, PaymentStatus | Payment records and statuses |

### Table Relationships

- Customers.CustomerID connects to Orders.CustomerID.
- Orders.OrderID connects to Payments.OrderID.

## Technical Support Applications

These exercises demonstrate how SQL can help investigate common application and data-related issues.

Examples include:

- **Failed transactions:** Retrieve orders and payments marked as failed.
- **Duplicate records:** Identify customer email addresses appearing more than once.
- **Customer account investigations:** Review customer, order, and payment information across related tables.
- **Transaction analysis:** Compare order amounts against average transaction values.
- **Payment status review:** Categorize payment records for further investigation.

## What I Learned

Through these exercises, I practiced:

- Retrieving and filtering specific database records.
- Understanding relationships between tables.
- Using joins to investigate related information.
- Applying aggregate functions to summarize data.
- Identifying duplicate records and filtering grouped results.
- Using conditional logic to categorize information.
- Understanding how SQL supports technical troubleshooting.

## Project Scope

This is a foundational SQL learning project using fictional sample data and simulated technical support scenarios.

The queries were written as practice exercises and have not been represented as production database work or live customer-data investigations.
