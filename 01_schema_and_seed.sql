Create database ShopDB;
GO

use ShopDB;

create table Categories(
CategoryID INT PRIMARY KEY, 
CategoryName VARCHAR(50)NOT NULL
);

Create table products(
ProductID INT PRIMARY KEY,
ProductName Varchar(50)NOT NULL,
Price Decimal(10,2)NOT NULL,
StockQuantity INT NOT NULL,
CategoryID INT NOT NULL, 
FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

INSERT INTO Categories (CategoryID, CategoryName)
VALUES
(1,'Electronics'),
(2, 'Clothing'),
(3, 'Groceries'),
(4, 'Books')
;
Go

INSERT INTO Products (ProductID, ProductName, Price, StockQuantity, CategoryID)
VALUES
(101, 'Wireless Mouse', 1500.00, 25, 1),
(102, 'USB-C Hub', 3200.00, 12, 1),
(103, 'Mechanical Keyboard', 7500.00, 0, 1),
(104, 'Cotton T-Shirt', 1200.00, 40, 2),
(105, 'Denim Jacket', 4500.00, 8, 2),
(106, 'Running Shoes', 6000.00, 15, 2),
(107, 'Arabica Coffee Beans (500g)', 950.00, 30, 3),
(108, 'Organic Honey (1kg)', 1400.00, 18, 3),
(109, 'SQL Basics Handbook', 2500.00, 10, 4),
(110, 'Clean Code', 4200.00, 5, 4);
Go
