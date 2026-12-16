# Exercise 7: SQL Support Troubleshooting

## Objective

Apply SQL queries to investigate common application and customer support issues, including failed payments, missing records, duplicate customer information, and order history.

## SQL Concepts Covered

| SQL Concept | Purpose |
|---|---|
| `SELECT` | Retrieves database records |
| `WHERE` | Filters records |
| `INNER JOIN` | Retrieves matching records from multiple tables |
| `LEFT JOIN` | Includes all records from the left table |
| `GROUP BY` | Groups records |
| `HAVING` | Filters grouped results |
| `COUNT()` | Counts records |
| `IS NULL` | Finds missing values |

## Sample Database

**Customers**

| CustomerID | Name | Email |
|---|---|---|
| 1 | John Smith | john@email.com |
| 2 | Maria Lopez | maria@email.com |
| 3 | David Brown | david@email.com |
| 4 | Sarah Wilson | sarah@email.com |

**Orders**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |
| 502 | 2 | 85.00 | Failed |
| 503 | 3 | 220.00 | Pending |
| 504 | 1 | 75.00 | Failed |
| 505 | 2 | 125.00 | Completed |

**Payments**

| PaymentID | OrderID | PaymentStatus |
|---|---|---|
| 1001 | 501 | Successful |
| 1002 | 502 | Failed |
| 1003 | 503 | Pending |
| 1004 | 504 | NULL |
| 1005 | 505 | Successful |

---

## Query 1: Investigate Failed Payments

**Scenario:** A customer reports that a payment failed. Support needs to identify the affected customer and order.

```sql
SELECT
    Customers.Name,
    Orders.OrderID,
    Orders.Amount,
    Orders.Status,
    Payments.PaymentStatus
FROM Customers
INNER JOIN Orders
    ON Customers.CustomerID = Orders.CustomerID
INNER JOIN Payments
    ON Orders.OrderID = Payments.OrderID
WHERE Payments.PaymentStatus = 'Failed';
```

**Explanation:**

- Joins customer, order, and payment information.
- Filters the results to show payments with a Failed status.
- Helps identify which customer and order are associated with the failed payment.

**Expected Result:**

| Name | OrderID | Amount | Status | PaymentStatus |
|---|---|---:|---|---|
| Maria Lopez | 502 | 85.00 | Failed | Failed |

## Query 2: Find Orders with Missing Payment Information

**Scenario:** Support needs to investigate orders that do not have a recorded payment status.

```sql
SELECT
    Orders.OrderID,
    Orders.CustomerID,
    Orders.Amount,
    Payments.PaymentStatus
FROM Orders
LEFT JOIN Payments
    ON Orders.OrderID = Payments.OrderID
WHERE Payments.PaymentStatus IS NULL;
```

**Explanation:**

- `LEFT JOIN` keeps all orders in the results.
- `IS NULL` identifies orders where the payment status is missing.
- This can help identify incomplete payment records.

**Expected Result:**

| OrderID | CustomerID | Amount | PaymentStatus |
|---|---|---:|---|
| 504 | 1 | 75.00 | NULL |

Note: This query identifies missing payment statuses. It does not prove that a payment was never processed.

## Query 3: Find Customers with Multiple Failed Orders

**Scenario:** Support wants to identify customers who have more than one failed order.

```sql
SELECT
    CustomerID,
    COUNT(*) AS FailedOrderCount
FROM Orders
WHERE Status = 'Failed'
GROUP BY CustomerID
HAVING COUNT(*) > 1;
```

**Explanation:**

- Filters orders with a Failed status.
- Groups the results by CustomerID.
- Counts failed orders for each customer.
- Returns customers with more than one failed order.

**Expected Result:**

No records are returned because no customer has more than one failed order in the sample data.

## Query 4: Find Customers Without Orders

**Scenario:** Support wants to identify customers who do not have any orders recorded.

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

- `LEFT JOIN` includes all customers.
- `IS NULL` filters customers without a matching order.
- Helps identify accounts with no order history.

**Expected Result:**

| CustomerID | Name | Email |
|---|---|---|
| 4 | Sarah Wilson | sarah@email.com |

## Query 5: Review Order Counts by Status

**Scenario:** Support wants to see how many orders are Completed, Failed, or Pending.

```sql
SELECT
    Status,
    COUNT(*) AS OrderCount
FROM Orders
GROUP BY Status
ORDER BY OrderCount DESC;
```

**Explanation:**

- Groups orders by status.
- Counts the number of orders in each group.
- Sorts the results from the highest count to the lowest.

**Expected Result:**

| Status | OrderCount |
|---|---:|
| Completed | 2 |
| Failed | 2 |
| Pending | 1 |

---

## Key Takeaways

- SQL can be used to investigate customer and transaction issues.
- Joins connect related information across tables.
- `IS NULL` helps identify missing information.
- `GROUP BY` and `HAVING` help identify repeated issues.
- Query results can help narrow down the cause of a reported problem.

## Technical Support Application

These queries demonstrate how SQL can assist with application troubleshooting by locating affected customers, reviewing transaction records, identifying missing information, and finding patterns in failed orders.

SQL results are one part of an investigation. Additional application logs, error messages, and system checks may be needed to determine the actual cause of an issue.
