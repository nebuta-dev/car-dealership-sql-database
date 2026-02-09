-- --------------------------------------------------
-- CRUD operations (Create, Read, Update, Delete)
-- --------------------------------------------------

-- CREATE new records
INSERT INTO Customers
(Customer_First_Name, Customer_Last_Name, Customer_Address, Customer_Phone_No, Customer_Email, Account_Creation_Date)
VALUES
('James', 'Brown', '10 King Street, London', '07123456789', 'james.brown@email.com', '2024-10-12'),
('Emma', 'Clark', '45 Queen Street, Bristol', '07222333444', 'emma.clark@email.com', '2025-05-06'),
('Oliver', 'Smith', '8 Market Road, York', '07333444555', 'oliver.smith@email.com', '2026-01-02'),
('Sophie', 'Turner', '19 Hill View, Oxford', '07444555666', 'sophie.turner@email.com', CURDATE());

-- READ added records
SELECT * FROM Customers;
SELECT * FROM Employees;
SELECT * FROM Cars;
SELECT * FROM Dealerships;
SELECT * FROM Sales;
SELECT * FROM MaintenanceRecords;

-- UPDATE phone number for customer_ID 1
UPDATE Customers 
SET 
    Customer_Phone_No = '079988776655'
WHERE
    Customer_ID = 1;

SELECT * FROM Customers
WHERE
    Customer_ID = 1;

-- DELETE customer_ID 8
DELETE FROM Customers 
WHERE
    Customer_ID = 8;

-- --------------------------------------------------
-- SQL queries to retrieve useful data, like sales reports,
-- customer histories, or inventory lists
-- --------------------------------------------------

SELECT 
    Sale_ID, Sale_Date, Final_Price
FROM
    Sales;

-- Inventory List
SELECT 
    Car_Make, Car_Model, Car_Year, Car_Price
FROM
    Cars;

-- --------------------------------------------------
-- SQL queries to improve DB functionality
-- --------------------------------------------------

-- JOIN Query: Linking Sales, Customers and Cars tables
SELECT 
    Customers.Customer_First_Name,
    Customers.Customer_Last_Name,
    Cars.Car_Make,
    Cars.Car_Model
FROM
    Sales
        JOIN
    Customers ON Sales.Customer_ID = Customers.Customer_ID
        JOIN
    Cars ON Sales.Car_ID = Cars.Car_ID;

-- WHERE Filter: Find all the cars that are less than £20,000
SELECT 
    Car_Make, Car_Model, Car_Price
FROM
    Cars
WHERE
    Car_Price < 20000;

-- ORDER BY Query: to sort customers by account creation date
SELECT 
    Customer_First_Name,
    Customer_Last_Name,
    Account_Creation_Date
FROM
    Customers
ORDER BY Account_Creation_Date;
