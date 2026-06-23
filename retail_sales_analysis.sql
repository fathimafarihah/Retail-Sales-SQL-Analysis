USE RetailSalesDB;
GO

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    Price DECIMAL(10,2),
    SaleDate DATE
);

INSERT INTO Sales
VALUES
(1,'Laptop','Electronics',2,800,'2025-01-05'),
(2,'Phone','Electronics',3,500,'2025-01-10'),
(3,'Desk','Furniture',1,300,'2025-01-15'),
(4,'Chair','Furniture',4,120,'2025-01-20'),
(5,'Headphones','Electronics',5,100,'2025-01-25');

SELECT * FROM dbo.Sales;

SELECT
    Category,
    SUM(Quantity * Price) AS Revenue
FROM dbo.Sales
GROUP BY Category;

SELECT
    ProductName,
    Quantity * Price AS Revenue
FROM dbo.Sales
ORDER BY Revenue DESC;