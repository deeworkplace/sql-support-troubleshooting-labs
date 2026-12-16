# Exercise 3: SQL Joins

## Objective

Learn how to retrieve related records from multiple database tables using SQL joins.

## SQL Concepts Covered

| SQL Concept | Purpose |
|---|---|
| `INNER JOIN` | Returns records that have matching values in both tables |
| `LEFT JOIN` | Returns all records from the left table and matching records from the right table |
| `ON` | Specifies the columns used to match records |

## Sample Database

The exercises use two tables.

**Customers**

| CustomerID | Name | Email |
|---|---|---|
| 1 | John Smith | john@email.com |
| 2 | Maria Lopez | maria@email.com |
| 3 | David Brown | david@email.com |

**Orders**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |
| 502 | 2 | 85.00 | Failed |
| 503 | 3 | 220.00 | Pending |

The tables are related through the `CustomerID` column.

---

## Query 1: Retrieve Customer Orders Using INNER JOIN

**Scenario:** A customer contacts support about an order. The agent needs to see the customer's name along with the order details.

```sql
SELECT
    Customers.Name,
    Orders.OrderID,
    Orders.Amount,
    Orders.Status
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;
```

**Explanation:**

- `SELECT` specifies the information to retrieve.
- `FROM Customers` identifies the first table.
- `INNER JOIN Orders` connects the Orders table.
- `ON` matches records using CustomerID.

`INNER JOIN` returns only records that have matching CustomerID values in both tables.

**Expected Result:**

| Name | OrderID | Amount | Status |
|---|---|---:|---|
| John Smith | 501 | 150.00 | Completed |
| Maria Lopez | 502 | 85.00 | Failed |
| David Brown | 503 | 220.00 | Pending |

## Query 2: Retrieve All Customers Using LEFT JOIN

**Scenario:** Support needs to review all customers, including customers who have not placed an order.

```sql
SELECT
    Customers.Name,
    Orders.OrderID,
    Orders.Amount,
    Orders.Status
FROM Customers
LEFT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID;
```

**Explanation:**

`LEFT JOIN` returns every record from the Customers table, even when there is no matching record in Orders.

When no matching order exists, the order columns return `NULL`.

**Expected Result:**

With the current sample data, all three customers have matching orders, so the result is the same as Query 1.

## Query 3: Find Customers Without Orders

**Scenario:** Support wants to identify customers who have not placed any orders.

```sql
SELECT
    Customers.CustomerID,
    Customers.Name,
    Customers.Email
FROM Customers
LEFT JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;
```

**Explanation:**

- `LEFT JOIN` keeps all customers in the result.
- `WHERE Orders.OrderID IS NULL` filters for customers without a matching order.

**Expected Result:**

There are no matching records in the current sample data because every customer has an order.

If a customer without an order existed, that customer would appear in the result.

---

## Key Takeaways

- `INNER JOIN` returns matching records from both tables.
- `LEFT JOIN` keeps all records from the left table.
- `ON` defines how the tables are connected.
- `NULL` can help identify records without a matching entry.

## Technical Support Application

SQL joins are useful when investigating customer issues that involve multiple database tables. For example, an agent can connect customer information with order records to investigate missing orders, failed transactions, or incorrect account details.
