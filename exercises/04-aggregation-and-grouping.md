# Exercise 4: SQL Aggregation and Grouping

## Objective

Practice summarizing database records using aggregate functions and grouping. These queries are useful when reviewing order totals, counting transactions, and identifying recurring issues.

## SQL Concepts Covered

| SQL Concept | Purpose |
|---|---|
| `COUNT()` | Counts records |
| `SUM()` | Calculates the total of numeric values |
| `AVG()` | Calculates the average value |
| `MIN()` | Returns the lowest value |
| `MAX()` | Returns the highest value |
| `GROUP BY` | Groups records with matching values |
| `HAVING` | Filters grouped results |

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

## Query 1: Count Total Orders

**Scenario:** Support wants to know how many orders are stored in the database.

```sql
SELECT COUNT(*) AS TotalOrders
FROM Orders;
```

**Explanation:**

- `COUNT(*)` counts all rows in the table.
- `AS TotalOrders` gives the result column a readable name.

**Expected Result:**

| TotalOrders |
|---:|
| 5 |

## Query 2: Calculate Total Order Amount

**Scenario:** Support needs to calculate the combined value of all orders.

```sql
SELECT SUM(Amount) AS TotalAmount
FROM Orders;
```

**Explanation:**

`SUM()` adds together all values in the Amount column.

**Expected Result:**

| TotalAmount |
|---:|
| 655.00 |

## Query 3: Calculate Average Order Amount

**Scenario:** Support wants to find the average order amount.

```sql
SELECT AVG(Amount) AS AverageAmount
FROM Orders;
```

**Explanation:**

`AVG()` calculates the average of the values in the Amount column.

**Expected Result:**

| AverageAmount |
|---:|
| 131.00 |

## Query 4: Group Orders by Status

**Scenario:** Support wants to see how many orders are Completed, Failed, or Pending.

```sql
SELECT
    Status,
    COUNT(*) AS OrderCount
FROM Orders
GROUP BY Status;
```

**Explanation:**

- `GROUP BY Status` groups orders with the same status.
- `COUNT(*)` counts the orders in each group.

**Expected Result:**

| Status | OrderCount |
|---|---:|
| Completed | 2 |
| Failed | 2 |
| Pending | 1 |

## Query 5: Find Customers with More Than One Order

**Scenario:** Support wants to identify customers who have placed multiple orders.

```sql
SELECT
    CustomerID,
    COUNT(*) AS OrderCount
FROM Orders
GROUP BY CustomerID
HAVING COUNT(*) > 1;
```

**Explanation:**

- `GROUP BY CustomerID` groups orders by customer.
- `COUNT(*)` counts the orders for each customer.
- `HAVING COUNT(*) > 1` returns only customers with more than one order.

**Expected Result:**

| CustomerID | OrderCount |
|---|---:|
| 1 | 2 |
| 2 | 2 |

---

## Key Takeaways

- Aggregate functions summarize data.
- `COUNT()` counts records.
- `SUM()` calculates totals.
- `AVG()` calculates averages.
- `MIN()` and `MAX()` find the lowest and highest values.
- `GROUP BY` organizes records into groups.
- `HAVING` filters grouped results.

## Technical Support Application

Aggregation and grouping help support teams review transaction volumes, calculate order totals, identify customers with multiple transactions, and investigate patterns such as repeated failed orders.
