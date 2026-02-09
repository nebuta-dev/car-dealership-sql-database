-- --------------------------------------------------
-- Main Tables CREATION and INSERT INTO
-- --------------------------------------------------

DROP DATABASE IF EXISTS carDatabase;
CREATE DATABASE carDatabase;
USE carDatabase;
 
-- Clean up tables if rerun
DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS MaintenanceRecords;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Dealerships;

-- Creating and Inserting first records in Dealerships table
CREATE TABLE Dealerships (
    Dealership_ID INT AUTO_INCREMENT PRIMARY KEY,
    Dealership_Location_Name VARCHAR(50) NOT NULL,
    Dealership_Address VARCHAR(100) NOT NULL,
    Dealership_Phone_No VARCHAR(50) NOT NULL
); 

INSERT INTO Dealerships
(Dealership_Location_Name, Dealership_Address, Dealership_Phone_No)
VALUES
('Downtown Motors', '12 Main St, Plymouth','01234 567890'),
('Downtown Motors', '4 High St, Glasgow', '01234 567890'),
('Downtown Motors', '12 Rainbow St, Rainham', '01234 567890'),
('Downtown Motors', '45 West End st Stoke Newington','09876543210');

-- Creating and Inserting first records in Cars table
CREATE TABLE Cars (
    Car_ID INT AUTO_INCREMENT PRIMARY KEY,
    Car_Make VARCHAR(50) NOT NULL,
    Car_Model VARCHAR(50) NOT NULL,
    Car_Year INT,
    Car_Price DECIMAL(9 , 2 ),
    Car_Vin VARCHAR(50) NOT NULL,
    Car_Licence VARCHAR(50),
    Car_Paint_Colour VARCHAR(50),
    Car_Mileage INT,
    Dealership_ID INT NOT NULL,
    FOREIGN KEY (Dealership_ID)
        REFERENCES Dealerships (Dealership_ID),
    CONSTRAINT VIN UNIQUE (Car_Vin),
    CONSTRAINT Mileage CHECK (Car_Mileage >= 0)
);

INSERT INTO Cars
(Car_Make, Car_Model, Car_Year, Car_Price, Car_Vin, Car_Licence, Car_Paint_Colour, Car_Mileage, Dealership_ID)
VALUES
('Toyota', 'Corolla', 2021, 18500.00, 'JTDBR32E720123456', 'AB21 XYZ', 'White', 15000, 1),
('Ford', 'Focus', 2019, 14500.00, 'WF0AXXWPMAX654321', 'CD19 ABC', 'Blue', 32000, 1),
('Nissan', 'Micra', 2022, 15000.00, 'DERAIXMPWAX784123','CD20 ABC', 'Blue', 32000, 1),
('BMW', '3 Series', 2022, 32000.00, 'WBA8E9G59GNU12345', 'EF22 BMW', 'Black', 8000, 2);
 
-- Creating and Inserting first records in Customers table
CREATE TABLE Customers (
    Customer_ID INT AUTO_INCREMENT PRIMARY KEY,
    Customer_First_Name VARCHAR(50) NOT NULL,
    Customer_Last_Name VARCHAR(50) NOT NULL,
    Customer_Address VARCHAR(50),
    Customer_Phone_No VARCHAR(50) NOT NULL,
    Customer_Email VARCHAR(50) NOT NULL,
    Account_Creation_Date DATE,
    CONSTRAINT email UNIQUE (Customer_Email)
);
 
INSERT INTO Customers
(Customer_First_Name, Customer_Last_Name, Customer_Address, Customer_Phone_No, Customer_Email, Account_Creation_Date)
VALUES
('Alice', 'Wonderland', '22 Maple Ave, Manchester','07444444444','alice.wonderland@email.com', '2023-01-10'),
('Brian', 'Wilson', '9 Cedar Close, Paisley','0755785614','brian.wilson@email.com', '2023-05-03'),
('Bill', 'Clinton','9 Marlborough, Romford', '0755785614','bill.clinton@email.com', '2024-05-07'),
('Sophie', 'Miller', '14 Birch Way, Glemnock','07666 666666', 'sophie.miller@email.com', '2023-03-12');
 
-- Creating and Inserting first records in Employees table
CREATE TABLE Employees (
    Employee_ID INT AUTO_INCREMENT PRIMARY KEY,
    Employee_First_Name VARCHAR(50) NOT NULL,
    Employee_Last_Name VARCHAR(50) NOT NULL,
    Employee_Address VARCHAR(50),
    Employee_Phone_No VARCHAR(50) NOT NULL,
    Employee_Email VARCHAR(50) NOT NULL,
    Employee_Hire_Date DATE,
    Employee_Position ENUM('CEO', 'Sales Manager', 'Sales Assistant', 'Sales Trainee', 'Mechanic'),
    Dealership_ID INT NOT NULL,
    FOREIGN KEY (Dealership_ID)
        REFERENCES Dealerships (Dealership_ID)
);
 
INSERT INTO Employees
(Employee_First_Name, Employee_Last_Name, Employee_Address, Employee_Phone_No, Employee_Email, Employee_Hire_Date, Employee_Position, Dealership_ID)
VALUES
('John', 'Smith', '12 BottomLane, Plymouth',  '07859868935', 'john.smith@dm.com', '2021-03-15', 'CEO', 1),
('Emily', 'Brown', '88 Pine Road, Glasgow', '07925 222342', 'emily.brown@dm.com','2020-07-01', 'Sales Manager', 2),
('Swift', 'Taylor', '5 Elm Street, Rainham', '07933 3333253', 'swift.taylor@dm.com', '2019-03-20', 'Sales Assistant',3),
('Mark', 'Walberg', '54 Rosemary Street, Stamfordhill', '07933 786545', 'mark.wlberg@dm.com', '2017-04-15','Sales Trainee', 4);
 
-- Creating and Inserting first records in Sales table
CREATE TABLE Sales (
    Sale_ID INT AUTO_INCREMENT PRIMARY KEY,
    Sale_Date DATE NOT NULL,
    Final_Price DECIMAL(9 , 2 ) NOT NULL,
    Dealership_ID INT NOT NULL,
    Employee_ID INT NOT NULL,
    Customer_ID INT NOT NULL,
    Car_ID INT NOT NULL,
    FOREIGN KEY (Dealership_ID)
        REFERENCES Dealerships (Dealership_ID),
    FOREIGN KEY (Employee_ID)
        REFERENCES Employees (Employee_ID),
    FOREIGN KEY (Customer_ID)
        REFERENCES Customers (Customer_ID),
    FOREIGN KEY (Car_ID)
        REFERENCES Cars (Car_ID),
    CONSTRAINT finalPrice CHECK (Final_Price >= 0)
);
 
INSERT INTO Sales
(Sale_Date, Final_Price, Dealership_ID, Employee_ID, Customer_ID, Car_ID)
VALUES
('2023-01-10', 18000.00, 1, 3, 1, 2),
('2023-05-10', 14500.00, 2, 2, 2, 1),
('2024-05-07', 14900.00, 3, 2, 3, 4),
('2023-03-30', 32000.00, 4, 4, 4, 3);

-- --------------------------------------------------
-- LEVEL-UP OPPORTUNITIES
-- --------------------------------------------------

CREATE TABLE MaintenanceRecords (
    Maintenance_ID INT AUTO_INCREMENT PRIMARY KEY,
    Maintenance_Description VARCHAR(100) NOT NULL,
    Maintenance_Date DATE,
    Car_ID INT NOT NULL,
    FOREIGN KEY (Car_ID)
        REFERENCES Cars (Car_ID),
    Employee_ID INT NOT NULL,
    FOREIGN KEY (Employee_ID)
        REFERENCES Employees (Employee_ID)
);

INSERT INTO MaintenanceRecords
(Maintenance_Description, Maintenance_Date, Car_ID, Employee_ID)
VALUES
('Oil Check', '2024-10-02', 1, 2),
('Break test', '2025-12-30', 3, 1),
('Tire pressure', '2023-10-05', 4, 3),
('Light bulb change', '2025-09-15', 1, 3);
