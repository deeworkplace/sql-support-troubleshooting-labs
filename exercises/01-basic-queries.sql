
-- =====================================================
-- SQL FUNDAMENTALS FOR TECHNICAL SUPPORT
-- Exercise 1: Basic Queries
-- Topics: SELECT, FROM, WHERE
-- =====================================================

-- PURPOSE:
-- Practice retrieving records from database tables
-- and filtering results based on specific conditions.
--
-- SAMPLE TABLES:
-- Customers(CustomerID, Name, Email)
-- Orders(OrderID, CustomerID, Amount, Status)


-- -----------------------------------------------------
-- QUERY 1: Retrieve All Customer Records
-- -----------------------------------------------------
-- OBJECTIVE:
-- Retrieve every column and record from the Customers table.
--
-- CONCEPTS:
-- SELECT * retrieves all columns.
-- FROM specifies the table being queried.

SELECT *
FROM Customers;


-- -----------------------------------------------------
-- QUERY 2: Retrieve Selected Customer Information
-- -----------------------------------------------------
-- OBJECTIVE:
-- Retrieve only the customer ID, name, and email.
--
-- CONCEPTS:
-- Specify individual column names after SELECT
-- when you only need particular information.

SELECT
    CustomerID,
    Name,
    Email
FROM Customers;


-- -----------------------------------------------------
-- QUERY 3: Find Orders with a Failed Status
-- -----------------------------------------------------
-- OBJECTIVE:
-- Retrieve orders where the status is Failed.
--
-- CONCEPTS:
-- WHERE filters records based on a condition.
-- Text values are enclosed in single quotation marks.

SELECT *
FROM Orders
WHERE Status = 'Failed';


-- -----------------------------------------------------
-- KEY TAKEAWAYS
-- -----------------------------------------------------
-- SELECT: Specifies which columns to retrieve.
-- FROM: Specifies which table contains the data.
-- WHERE: Filters records based on a condition.
-- *: Represents all columns in a table.
