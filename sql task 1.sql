create DATABASE ECommercedb;
use ECommercedb ;
create table Products (
ProductID int,
ProductName varchar(50),
Category varchar(50),
Price int,
Stock int,
Rating decimal(2,1),
Discount VARCHAR(30)
);
INSERT INTO Products VALUES
(101,'Samsung Phone','Electronics',25000,15,4.5,10),
(102,'Nike Shoes','Fashion',3500,25,4.2,15),
(103,'Apple iPhone','Electronics',75000,8,4.8,NULL),
(104,'Puma T-Shirt','Fashion',1200,40,3.9,20),
(105,'Dell Laptop','Electronics',55000,5,4.6,5),
(106,'Wooden Chair','Furniture',4500,12,4.1,NULL),
(107,'Samsung TV','Electronics',42000,0,4.3,12),
(108,'Office Table','Furniture',8500,10,4.0,8),
(109,'Adidas Shoes','Fashion',5000,18,4.7,10),
(110,'HP Laptop','Electronics',48000,7,4.4,NULL);
SELECT * FROM Products;
SELECT DISTINCT ProductName,Price,Rating FROM Products
WHERE Price BETWEEN 3000 AND 60000 AND Rating > 4.2 AND Stock > 0
ORDER BY Rating DESC;
SELECT * FROM Products ORDER BY Price DESC LIMIT 3;
SELECT 
MAX(Price) AS MAX,
MIN(Price) AS MIN,
AVG(Price) AS AVG,
SUM(Price) AS SUM FROM Products
WHERE Category = 'Electronics' AND Discount IS NOT NULL;
SELECT DISTINCT * FROM Products WHERE (ProductName LIKE 'S%' OR ProductName LIKE '%Laptop') AND (NOT Stock = 0);
UPDATE Products SET Price = Price+(Price*0.1) WHERE (Category = 'Electronics' AND Rating > 4.4) AND (Discount IS NULL OR Discount  <10);
set SQL_SAFE_UPDATES=0;
SELECT DISTINCT * FROM Products;
DELETE FROM Products WHERE (Stock = 0 OR Rating < 4.0) AND Price < 1500;
SELECT * FROM Products;
