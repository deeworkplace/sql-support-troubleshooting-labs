# Exercise 5: SQL Subqueries

## Objective

Learn how to use a query inside another query to retrieve records based on the results of a separate query.

## SQL Concepts Covered

| SQL Concept | Purpose |
|---|---|
| Subquery | A query nested inside another SQL query |
| `AVG()` | Calculates an average value |
| `IN` | Checks whether a value matches any value in a list |
| `SELECT` | Retrieves data from a table |
| `WHERE` | Filters records based on a condition |

## Sample Database

**Orders**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |
| 502 | 2 | 85.00 | Failed |
| 503 | 3 | 220.00 | Pending |
| 504 | 1 | 75.00 | Failed |
| 505 | 2 | 125.00 | Completed |

---

## Query 1: Find Orders Above the Average Amount

**Scenario:** Support wants to identify orders with amounts higher than the average order amount.

```sql
SELECT *
FROM Orders
WHERE Amount > (
    SELECT AVG(Amount)
    FROM Orders
);
```

**Explanation:**

- The inner query calculates the average order amount.
- The outer query retrieves orders with an amount greater than that average.
- The subquery runs as part of the main query.

**Expected Result:**

The average order amount is $131.00.

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |
| 503 | 3 | 220.00 | Pending |

## Query 2: Find Orders Belonging to Customers with Failed Orders

**Scenario:** Support wants to review all orders placed by customers who have at least one failed order.

```sql
SELECT *
FROM Orders
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
    WHERE Status = 'Failed'
);
```

**Explanation:**

- The inner query finds CustomerIDs associated with failed orders.
- `IN` checks whether each CustomerID in the outer query matches one of those results.
- The outer query retrieves all orders belonging to those customers, not just their failed orders.

**Expected Result:**

Customers 1 and 2 have failed orders. All their orders are returned.

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |
| 502 | 2 | 85.00 | Failed |
| 504 | 1 | 75.00 | Failed |
| 505 | 2 | 125.00 | Completed |

## Query 3: Find Customers Who Have Placed Orders

**Scenario:** Support wants to identify customers who have at least one order.

```sql
SELECT *
FROM Customers
WHERE CustomerID IN (
    SELECT CustomerID
    FROM Orders
);
```

**Explanation:**

- The inner query retrieves CustomerIDs from the Orders table.
- `IN` checks which customers have a matching CustomerID.
- The outer query returns the matching customer records.

**Expected Result:**

| CustomerID | Name | Email |
|---|---|---|
| 1 | John Smith | john@email.com |
| 2 | Maria Lopez | maria@email.com |
| 3 | David Brown | david@email.com |

---

## Key Takeaways

- A subquery is a query nested inside another query.
- The inner query provides results used by the outer query.
- Subqueries can be used with conditions such as `>`, `<`, and `IN`.
- Subqueries are useful when the filtering criteria depend on another query's results.

## Technical Support Application

Subqueries can help investigate transactions above a normal amount, identify customers associated with failed orders, and locate records based on information stored elsewhere in a database.
