select p.ProductName, p.ProductID
from Products p
where p.StockQuantity=0;

select * from products p
where p.Price>3000;

select p.ProductName, p.StockQuantity
from Products p
where p.StockQuantity<=10;

select p.ProductName, p.CategoryID
from products p
where p.CategoryID!=1;

select p.ProductName, p.Price, p.StockQuantity
from products p
where p.CategoryID=2 AND p.Price<=5000;

select p.ProductName, p.Price 
from products p
order by p.Price DESC;

select p.ProductName,p.Price,p.StockQuantity
from products p
where p.StockQuantity>0 
order by p.StockQuantity ASC;

select p.ProductName, p.CategoryID
from products p
where p.CategoryID=1
order by p.ProductName ASC;

select p.CategoryID, p.ProductName, p.Price
from products p
order by  p.Price DESC, p.CategoryID ASC;

SELECT p.ProductName, p.Price, c.CategoryName
FROM Products p
INNER JOIN Categories c
    ON p.CategoryID = c.CategoryID;

SELECT * FROM Categories;
SELECT * FROM Products;

select p.ProductName, p.ProductID, c.CategoryName
from products p
INNER JOIN Categories C
ON p.CategoryID=c.CategoryID;

select p.ProductName, p.price, c.CategoryName
from products p
inner join Categories c
on p.CategoryID=c.CategoryID
where c.CategoryName='Electronics';

select p.ProductName, p.StockQuantity, c.CategoryName
from products p
inner join Categories c
on p.CategoryID=c.CategoryID
where p.StockQuantity>0 
order by p.StockQuantity ASC;

select p.ProductName, p.Price, c.CategoryName
from products p
inner join Categories c
on p.CategoryID=c.CategoryID
where p.Price>2000 AND (c.CategoryName='Books' OR c.CategoryName='Clothing')
order by p.Price DESC;

select * from products;
select * from Categories;

select p.ProductName
from products p
where p.ProductName='Clean Code';

select * from products;
select * from Categories;

select p.ProductName, p.Price, p.StockQuantity
from products p
where (p.StockQuantity>=10 AND p.StockQuantity<=30)
order by p.StockQuantity DESC;

select p.ProductID, p.ProductName, p.Price, c.CategoryName
from products p
inner join Categories c
on p.CategoryID=c.CategoryID
order by c.CategoryName ASC;

select p.ProductName, p.StockQuantity , c.CategoryName
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
where p.StockQuantity=0;

select p.ProductName, p.Price, c.CategoryName
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
where (c.CategoryName='Electronics' OR c.CategoryName='Groceries')
and p.Price<2000
order by p.Price ASC;

select c.CategoryName, p.ProductName, p.Price, p.StockQuantity
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
where p.StockQuantity>0 and p.Price>=1500
order by c.CategoryName ASC, p.price DESC;

SELECT CategoryID, COUNT(*) AS TotalProducts
FROM Products
GROUP BY CategoryID;

select * from products;

select p.CategoryID, COUNT(*)AS Productcount
from products p
group by p.CategoryID;

select p.CategoryID,MIN(p.Price)AS Cheapest, MAX(p.Price) AS expensive
from products p
group by p.CategoryID;

select c.CategoryName,SUM(p.StockQuantity)AS TotalStock
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
group by c.CategoryName
order by TotalStock DESC;

use ShopDB;

select p.ProductName, p.Price, p.StockQuantity
from products p
where p.StockQuantity>0 and p.Price<3000
order by p.Price DESC;

select p.ProductID, p.ProductName, c.CategoryName, p.Price
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
where (c.CategoryName='Electronics' or c.CategoryName='Books')
and p.StockQuantity>0 and (p.Price>=1500 and p.Price<=5000)
order by c.CategoryName ASC , p.Price DESC;

select p.CategoryID,count(*)AS QualifyingProducts,AVG(p.Price)AS AvgPrice
from products p
where p.StockQuantity>0
group by p.CategoryID
order by AvgPrice DESC;

select c.CategoryName, MIN(p.Price)AS CheapestItem,MAX(p.Price)AS ExpensiveItem,SUM(p.Price * p.StockQuantity)AS TotalInventory
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
group by c.CategoryName
order by TotalInventory DESC;

select * from products;

select c.CategoryName,COUNT(*)AS TotalProducts,SUM(p.StockQuantity)AS TotalStock
from products p
inner join Categories c
on c.CategoryID=p.CategoryID
where p.Price>=1200 and c.CategoryName!='Groceries'
group by c.CategoryName
order by TotalStock DESC, c.CategoryName ASC;
