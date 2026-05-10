CREATE database Sales;
USE  Sales;
create table Sales_Transactions (
Txn_ID INT,
Customer_ID VARCHAR(10),
Customer_Name VARCHAR(50),
Product_ID VARCHAR(10),
Quantity INT,
Txn_Amount INT,
Txn_Date DATE,
City VARCHAR(50)
);

INSERT INTO Sales_Transactions VALUES
(201, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(202, 'C102', 'Anjali Rao', 'P12', 1, 1500, '2025-12-01', 'Bengaluru'),
(203, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai'),
(204, 'C103', 'Suresh Iyer', 'P13', 3, 6000, '2025-12-02', 'Chennai'),
(205, 'C104', 'Neha Singh', 'P14', NULL, 2500, '2025-12-02', 'Delhi'),
(206, 'C105', 'N/A', 'P15', 1, NULL, '2025-12-03', 'Pune'),
(207, 'C106', 'Amit Verma', 'P16', 1, 1800, NULL, 'Pune'),
(208, 'C101', 'Rahul Mehta', 'P11', 2, 4000, '2025-12-01', 'Mumbai');

-- Question 1 : Define Data Quality in the context of ETL pipelines. Why is it more than just data 
-- cleaning?

-- Answer 1 :Data Quality in ETL pipelines means ensuring that data is accurate, complete,
-- consistent, valid, and reliable before loading into the target system.
-- It is more than just data cleaning because it also includes:
-- Checking duplicates,
-- Validating data,
-- Maintaining consistency,
-- Enforcing integrity,
-- Handling missing values.

-- Example from dataset:
-- Duplicate record of C101
-- Null Quantity
-- Missing Txn_Amount
-- Invalid Customer_ID C105


-- Question 2 : Explain why poor data quality leads to misleading dashboards and incorrect decisions.

-- Answer 2 : Poor data quality creates incorrect dashboards and reports because business decisions
 -- depend on accurate data.
-- Examples from dataset:
-- Duplicate records increase sales wrongly.
-- Null amount affects revenue calculation.
-- Invalid customer IDs create incorrect customer analysis.
-- As a result, companies may take wrong business decisions.


-- Question 3 : What is duplicate data? Explain three causes in ETL pipelines.

-- Answer 3 : Duplicate data means repeated records representing the same transaction or entity.
-- Example:
-- The transaction of C101 appears twice in the dataset.
-- Three causes of duplicate data:
-- Same source file loaded multiple times
-- Missing business key validation
-- Data coming from multiple systems. 

SELECT 
    Customer_ID,
    Product_ID,
    COUNT(*) AS Duplicate_Count
FROM Sales_Transactions
GROUP BY Customer_ID, Product_ID
HAVING COUNT(*) > 1;


-- Question 4 : Differentiate between exact, partial, and fuzzy duplicates.

-- Answer 4 : Difference between Exact, Partial, and Fuzzy duplicates are:-
--  : Type	                  Meaning	                               Example    
-- Exact Duplicate	       Entire record is identical	     Two identical C101 rows
-- Partial Duplicate       Some fields are same	             Same customer with different city
-- Fuzzy Duplicate	       Similar but not exact	         “Rahul Mehta” and “Rahul M.”


-- Question 5 : Why should data validation be performed during transformation rather than after loading?

-- Answer 5 : Data validation should be performed during transformation because it prevents incorrect 
-- data from entering the target database.

-- Benefits:
-- Improves data quality,
-- Reduces errors,
-- Saves correction time,
-- Maintains data integrity.

-- Example:
-- Null Quantity and Txn_Amount can be detected before loading.

SELECT *
FROM Sales_Transactions
WHERE Quantity IS NULL
   OR Txn_Amount IS NULL
   OR Txn_Date IS NULL;


-- Question 6 : Explain how business rules help in validating data accuracy. Give an example.

-- Answer 6 : Business rules are predefined conditions used to check whether data is correct and
--  meaningful.
-- They help maintain:
-- Consistency,
-- Accuracy,
-- Reliability of data.
-- Example Business Rules:
-- Quantity should not be NULL
-- Txn_Amount should not be NULL

SELECT *
FROM Sales_Transactions
WHERE Quantity IS NULL
   OR Txn_Amount IS NULL
   OR Txn_Date IS NULL;
   

-- Question 7 : Write an SQL query on to list all duplicate keys and their counts using the
-- business key (Customer_ID + Product_ID + Txn_Date + Txn_Amount )

-- Answer 7 : 
SELECT 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount,
    COUNT(*) AS Duplicate_Count
FROM Sales_Transactions
GROUP BY 
    Customer_ID,
    Product_ID,
    Txn_Date,
    Txn_Amount
HAVING COUNT(*) > 1;

-- Question 8 : Enforcing Referential Integrity
-- Assume the following table:

-- CustomerID      CustomerName            City
-- C101             Rahul Mehta             Mumbai
-- C102             Anjali Rao              Bengaluru
-- C103				Suresh Iyer				Chennai
-- C104			    Neha Singh              Delhi
    
-- Answer 8 : 

CREATE TABLE Customers_Master (
    Customer_ID VARCHAR(10),
    CustomerName VARCHAR(50),
    City VARCHAR(50)
);
INSERT INTO Customers_Master VALUES
('C101', 'Rahul Mehta', 'Mumbai'),
('C102', 'Anjali Rao', 'Bengaluru'),
('C103', 'Suresh Iyer', 'Chennai'),
('C104', 'Neha Singh', 'Delhi');

SELECT 
    s.Customer_ID
FROM Sales_Transactions s
LEFT JOIN Customers_Master c
ON s.Customer_ID = c.Customer_ID
WHERE c.Customer_ID IS NULL;

-- Identify Sales_Transactions.Customer_ID values that violate referential integrity when joined with
-- Customers_Master and write a query to detect such violations.