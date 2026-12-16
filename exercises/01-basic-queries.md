
# Exercise 1: Basic SQL Queries

## Objective

Learn how to retrieve records from database tables and filter results using basic SQL statements.

## SQL Concepts

| Command | Description |
|---|---|
| `SELECT` | Specifies which columns to retrieve. |
| `FROM` | Identifies the table containing the data. |
| `WHERE` | Filters records based on a condition. |
| `*` | Selects all columns from a table. |

## Sample Database

### Customers Table

| CustomerID | Name | Email |
|---|---|---|
| 101 | John Smith | john@email.com |
| 102 | Maria Lopez | maria@email.com |
| 103 | David Brown | david@email.com |

### Orders Table

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 101 | 150 | Completed |
| 502 | 102 | 85 | Failed |
| 503 | 103 | 220 | Pending |

## Query 1: Retrieve All Customer Records

**Scenario:** A support analyst needs to view all available customer information.

```sql
SELECT *
FROM Customers;
```

**Explanation:**
- `SELECT *` retrieves all columns.
- `FROM Customers` specifies the source table.

**Expected Result:**

| CustomerID | Name | Email |
|---|---|---|
| 101 | John Smith | john@email.com |
| 102 | Maria Lopez | maria@email.com |
| 103 | David Brown | david@email.com |

## Query 2: Retrieve Specific Customer Information

**Scenario:** A support analyst only needs the customer ID, name, and email.

```sql
SELECT
    CustomerID,
    Name,
    Email
FROM Customers;
```

**Explanation:**

Instead of retrieving every column, the query specifies only the information needed.

**Expected Result:**

| CustomerID | Name | Email |
|---|---|---|
| 101 | John Smith | john@email.com |
| 102 | Maria Lopez | maria@email.com |
| 103 | David Brown | david@email.com |

## Query 3: Find Orders with a Failed Status

**Scenario:** A support analyst needs to investigate orders marked as failed.

```sql
SELECT *
FROM Orders
WHERE Status = 'Failed';
```

**Explanation:**
- `WHERE` filters the records.
- Only records matching `Status = 'Failed'` are returned.

**Expected Result:**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 502 | 102 | 85 | Failed |

## Key Takeaways

- `SELECT` determines which columns are retrieved.
- `FROM` identifies the source table.
- `WHERE` filters records based on specified conditions.
- `SELECT *` retrieves all columns, while specifying column names retrieves only selected information.

## Technical Support Application

These basic SQL commands can help support analysts retrieve customer information, review transaction records, and narrow down issues during application troubleshooting.
