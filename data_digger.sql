CREATE DATABASE DATA_DIGGER;
USE DATA_DIGGER;

CREATE TABLE CUSTOMER (
CustomerID INT PRIMARY key,
Name varchar(50),
Email varchar(100),
Address varchar(100));

INSERT INTO CUSTOMER (CustomerID,Name,Email,Address)
VALUES (1,'VISHAL','vishal@gmail.com','changodar'),
(2,'kripal','kripal@gmail.com','gujarat'),
(3,'jayal','jayal@gmail.com','russia'),
(4,'meet','meet@gmail.com','Uganda'),
(5,'mohit','mohit@gmail.com','london');


select * from CUSTOMER;

-- updating a customer Address

UPDATE CUSTOMER
SET Address = 'india'
WHERE CustomerID = 1;

SELECT * FROM CUSTOMER;

-- DELETE A PERSON
delete FROM CUSTOMER
WHERE CustomerID = 2;

-- DISPLAY THE RECORD WHOSE NAME IS "ALICE"
SELECT Name from CUSTOMER
WHERE Name = "ALICE";

CREATE TABLE ORDERS(OrderID INT PRIMARY KEY,
CustomerID INT NOT NULL,
OrderDate DATE ,
TotalAmount int);

INSERT INTO ORDERS (OrderID, CustomerID, OrderDate, TotalAmount)
VALUES 
(1, 101, '2026-02-01', 2500),
(2, 102, '2026-02-03', 1800),
(3, 103, '2026-02-05', 3200),
(4, 101, '2026-02-07', 1500),
(5, 104, '2026-02-10', 2750);

select * from ORDERS;

UPDATE ORDERS
SET TotalAmount = 3000
where OrderID = 1;

delete from ORDERS
WHERE OrderID = 1;

SELECT * from ORDERS
WHERE OrderDate > '2026-02-05';

SELECT 
    MAX(TotalAmount) AS Highest_Order,
    MIN(TotalAmount) AS Lowest_Order,
    AVG(TotalAmount) AS Average_Order
FROM ORDERS;

create table productstable(Productid INT primary KEY,
Productname varchar(100) NOT NULL,
Price DECIMAL(10,2) NOT NULL,
Stock INT NOT NULL);

INSERT INTO productstable(Productid,Productname,Price,Stock)
values
(1, 'Laptop', 55000.00, 10),
(2, 'Smartphone', 20000.00, 25),
(3, 'Headphones', 1500.50, 50),
(4, 'Keyboard', 800.00, 40),
(5, 'Mouse', 500.00, 60);

SELECT * 
FROM ProductsTable
ORDER BY Price DESC;

UPDATE productstable
SET Price = 500
WHERE ProductID = 3;

select * from productstable;

delete from  productstable
where ProductID = 3;

select Productname from productstable
where price between 500 and 2000;

SELECT MAX(Price) AS Most_Expensive,
       MIN(Price) AS Cheapest
FROM productstable;

create table orderDetailstable(OrderDetailID int primary key,
OrderId int Not null,
ProductID int not null,
Quantity int not null,
Subtotal int not null);


insert into OrderDetailstable(OrderDetailID,OrderID,ProductID,Quantity,Subtotal)
values
(1, 101, 5, 2, 1000),
(2, 101, 8, 1, 1500),
(3, 102, 3, 4, 800),
(4, 103, 2, 3, 900),
(5, 104, 7, 5, 2500);

select * from OrderDetailstable;

SELECT SUM(Subtotal) AS Total_Revenue
FROM OrderDetailstable;

SELECT ProductID, SUM(Quantity) AS Total_Ordered
FROM OrderDetailstable
GROUP BY ProductID
ORDER BY Total_Ordered DESC
LIMIT 3;

SELECT COUNT(*) AS Times_Sold
FROM OrderDetailstable
WHERE ProductID = 5;

























