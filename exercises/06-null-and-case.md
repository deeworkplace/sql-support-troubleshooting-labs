# Exercise 6: Handling NULL Values and CASE Statements

## Objective

Learn how to identify missing database values and use conditional logic to categorize records. These techniques are useful when investigating incomplete customer information and reviewing transaction statuses.

## SQL Concepts Covered

| SQL Concept | Purpose |
|---|---|
| `NULL` | Represents a missing or unknown value |
| `IS NULL` | Finds records with missing values |
| `IS NOT NULL` | Finds records that contain a value |
| `COALESCE()` | Replaces NULL with another value |
| `CASE` | Applies conditional logic to query results |
| `ELSE` | Defines what happens when no condition matches |
| `END` | Marks the end of a CASE expression |

## Sample Database

**Payments**

| PaymentID | OrderID | PaymentStatus |
|---|---|---|
| 1001 | 501 | Successful |
| 1002 | 502 | Failed |
| 1003 | 503 | Pending |
| 1004 | 504 | NULL |
| 1005 | 505 | Successful |

---

## Query 1: Find Payments with Missing Statuses

**Scenario:** Support needs to identify payment records that do not have a recorded status.

```sql
SELECT *
FROM Payments
WHERE PaymentStatus IS NULL;
```

**Explanation:**

- `IS NULL` identifies records where PaymentStatus has no value.
- SQL uses `IS NULL` instead of `= NULL` to check for missing values.

**Expected Result:**

| PaymentID | OrderID | PaymentStatus |
|---|---|---|
| 1004 | 504 | NULL |

## Query 2: Find Payments with Recorded Statuses

**Scenario:** Support wants to review payment records that have a status assigned.

```sql
SELECT *
FROM Payments
WHERE PaymentStatus IS NOT NULL;
```

**Explanation:**

`IS NOT NULL` returns records where PaymentStatus contains a value.

**Expected Result:**

| PaymentID | OrderID | PaymentStatus |
|---|---|---|
| 1001 | 501 | Successful |
| 1002 | 502 | Failed |
| 1003 | 503 | Pending |
| 1005 | 505 | Successful |

## Query 3: Replace Missing Values Using COALESCE

**Scenario:** Support wants missing payment statuses to display as "Unknown" in the query results.

```sql
SELECT
    PaymentID,
    OrderID,
    COALESCE(PaymentStatus, 'Unknown') AS PaymentStatus
FROM Payments;
```

**Explanation:**

- `COALESCE()` returns the first non-NULL value.
- If PaymentStatus is NULL, the query displays "Unknown" instead.
- The original database value is not changed.

**Expected Result:**

| PaymentID | OrderID | PaymentStatus |
|---|---|---|
| 1001 | 501 | Successful |
| 1002 | 502 | Failed |
| 1003 | 503 | Pending |
| 1004 | 504 | Unknown |
| 1005 | 505 | Successful |

## Query 4: Categorize Payments Using CASE

**Scenario:** Support wants to organize payment records into categories based on their status.

```sql
SELECT
    PaymentID,
    PaymentStatus,
    CASE
        WHEN PaymentStatus = 'Successful' THEN 'Completed'
        WHEN PaymentStatus = 'Failed' THEN 'Needs Investigation'
        WHEN PaymentStatus = 'Pending' THEN 'Awaiting Payment'
        ELSE 'Unknown Status'
    END AS SupportCategory
FROM Payments;
```

**Explanation:**

- `CASE` evaluates each condition in order.
- `WHEN` specifies a condition.
- `THEN` defines the result when that condition is true.
- `ELSE` handles values that do not match any listed condition.
- `END` closes the CASE statement.

**Expected Result:**

| PaymentID | PaymentStatus | SupportCategory |
|---|---|---|
| 1001 | Successful | Completed |
| 1002 | Failed | Needs Investigation |
| 1003 | Pending | Awaiting Payment |
| 1004 | NULL | Unknown Status |
| 1005 | Successful | Completed |

---

## Key Takeaways

- `NULL` represents a missing or unknown value.
- Use `IS NULL` to find missing values.
- Use `IS NOT NULL` to find records with values.
- `COALESCE()` provides a replacement value when a field is NULL.
- `CASE` applies conditional logic to query results.
- `ELSE` handles records that do not match the specified conditions.

## Technical Support Application

These SQL techniques help identify incomplete records, review missing payment information, and categorize transactions for further investigation.
