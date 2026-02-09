-- --------------------------------------------------
-- LEVEL-UP OPPORTUNITIES
-- --------------------------------------------------

-- Triggers to automatically update a car status when a sale is made
ALTER TABLE Cars
ADD Car_Status ENUM('In_Stock', 'Out_Of_Stock') NOT NULL DEFAULT 'In_Stock';

SELECT * FROM Cars;

CREATE TRIGGER Sales_Trigger
AFTER INSERT ON Sales
FOR EACH ROW
    UPDATE Cars
    SET Car_Status = 'Out_Of_Stock'
    WHERE Car_ID = NEW.Car_ID;

INSERT INTO Sales
(Sale_Date, Final_Price, Dealership_ID, Employee_ID, Customer_ID, Car_ID)
VALUES
('2023-01-10', 18000.00, 1, 3, 1, 4);

-- A mini report query that groups sales by month with a SUM
SELECT 
    DATE_FORMAT(Sale_Date, '%m-%Y') AS Month_Sale,
    SUM(Final_Price) AS Total_Sales
FROM
    Sales
GROUP BY Month_Sale
ORDER BY Month_Sale;
