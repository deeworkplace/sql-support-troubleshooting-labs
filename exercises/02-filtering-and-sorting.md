# Exercise 2: Filtering and Sorting Data

## Objective

Practice retrieving specific records from a database by applying filtering conditions and sorting results. These techniques help technical support teams locate relevant customer and order information when investigating reported issues.

## SQL Concepts Covered

| SQL Concept | Purpose |
|---|---|
| `WHERE` | Filters records based on a condition |
| `AND` | Requires multiple conditions to be true |
| `OR` | Allows either condition to be true |
| `LIKE` | Searches for a matching text pattern |
| `ORDER BY` | Sorts query results |
| `ASC` | Sorts results in ascending order |
| `DESC` | Sorts results in descending order |

## Sample Database

The exercises use the following fictional tables:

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

---

## Query 1: Find Orders Above a Specific Amount

**Scenario:** A customer reports an unusually high order amount. Support needs to identify orders greater than $100.

```sql
SELECT *
FROM Orders
WHERE Amount > 100;
```

**Explanation:**

- `SELECT *` retrieves all columns.
- `FROM Orders` specifies the table.
- `WHERE Amount > 100` returns only orders with an amount greater than 100.

**Expected Result:**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |
| 503 | 3 | 220.00 | Pending |

## Query 2: Filter Using AND

**Scenario:** Support needs to find orders that have a Completed status and an amount greater than $100.

```sql
SELECT *
FROM Orders
WHERE Status = 'Completed'
AND Amount > 100;
```

**Explanation:**

The `AND` operator requires both conditions to be true before a record is returned.

**Expected Result:**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 501 | 1 | 150.00 | Completed |

## Query 3: Filter Using OR

**Scenario:** Support wants to review orders that are either Failed or Pending.

```sql
SELECT *
FROM Orders
WHERE Status = 'Failed'
OR Status = 'Pending';
```

**Explanation:**

The `OR` operator returns records when at least one of the specified conditions is true.

**Expected Result:**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 502 | 2 | 85.00 | Failed |
| 503 | 3 | 220.00 | Pending |

## Query 4: Search Using LIKE

**Scenario:** A support agent needs to locate a customer whose name starts with "Mar".

```sql
SELECT *
FROM Customers
WHERE Name LIKE 'Mar%';
```

**Explanation:**

- `LIKE` searches for a matching text pattern.
- `'Mar%'` finds names that begin with "Mar".
- `%` represents zero or more characters.

**Expected Result:**

| CustomerID | Name | Email |
|---|---|---|
| 2 | Maria Lopez | maria@email.com |

## Query 5: Sort Orders by Amount

**Scenario:** Support wants to review orders from the highest amount to the lowest amount.

```sql
SELECT *
FROM Orders
ORDER BY Amount DESC;
```

**Explanation:**

- `ORDER BY Amount` sorts records using the Amount column.
- `DESC` sorts from highest to lowest.

**Expected Result:**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 503 | 3 | 220.00 | Pending |
| 501 | 1 | 150.00 | Completed |
| 502 | 2 | 85.00 | Failed |

## Query 6: Sort Orders in Ascending Order

**Scenario:** Support wants to review orders starting with the lowest amount.

```sql
SELECT *
FROM Orders
ORDER BY Amount ASC;
```

**Explanation:**

`ASC` sorts records from lowest to highest. It is also the default sorting direction when no direction is specified.

**Expected Result:**

| OrderID | CustomerID | Amount | Status |
|---|---|---:|---|
| 502 | 2 | 85.00 | Failed |
| 501 | 1 | 150.00 | Completed |
| 503 | 3 | 220.00 | Pending |

---

## Key Takeaways

- `WHERE` filters records based on specified conditions.
- `AND` requires all conditions to be true.
- `OR` requires at least one condition to be true.
- `LIKE` searches for text patterns.
- `ORDER BY` sorts query results.
- `ASC` sorts from lowest to highest.
- `DESC` sorts from highest to lowest.

## Technical Support Application

Filtering and sorting are useful when investigating customer reports, locating failed transactions, reviewing order amounts, and narrowing down database records during application troubleshooting.
