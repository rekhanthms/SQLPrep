
---------------------------------------

--------------VIEWS____________________

---------------------------------------

--we will end up with more joins 


SELECT
    c.CustomerName,
    o.OrderId,
    p.ProductName,
    od.Quantity
FROM Customers c
INNER JOIN Orders o
ON c.CustomerId=o.CustomerId
INNER JOIN OrderDetails od
ON o.OrderId=od.OrderId
INNER JOIN Products p
ON od.ProductId=p.ProductId;

-- Instead we create a view table 

--Use JOINS;  Go is required as this is a batch sequence
Go

CREATE VIEW vwCustomerOrders
AS
SELECT
    c.CustomerName,
    o.OrderId,
    p.ProductName,
    od.Quantity
FROM Customers c
INNER JOIN Orders o
ON c.CustomerId=o.CustomerId
INNER JOIN OrderDetails od
ON o.OrderId=od.OrderId
INNER JOIN Products p
ON od.ProductId=p.ProductId;

GO 

select * from dbo.vwCustomerOrders  --view table

-- Hide complex joins, Security, Reusability,reporting

--Can't Group by, distinct, Aggregate functions Multiple tables
-- A view is a virtual table that stores only the sql query, not the actual data 


---------------------------------------------------------------------------------

---------------------- TEMP Table--------------------------------------------

-----------------------------------------------------------------------------------
-- local temp Table

CREATE TABLE #Orders
(
OrderId int,
Amount Decimal(10,2)
);

-- Local Temp Table is stored on  TEMpDB only visible to current session Automatically deleted when seesion ends

-- It uses TempDB for the storage

-- Global Temp Table 
-- Visible every session deleted after all sessions close
Create Table ##Orders
(
OrderID int
);

SELECT name, object_id, create_date 
FROM tempdb.sys.tables 
WHERE name LIKE '##%';

SELECT *
FROM Orders
WHERE OrderDate=CAST(GETDATE() AS DATE)

SELECT *
INTO #TodayOrders
FROM Orders
WHERE OrderDate=CAST(GETDATE() AS DATE);


--#TodayOrders Table variable

---------------------------------------------------------------------------------

---------------------- CTE Common Table Expression---------------------------------

-----------------------------------------------------------------------------------


-- It is a temporary named result set that exists only for the next query
-- used to -simplify complex queries, -Replace nested subqueries, B-Build recursive queries

WITH HighOrders AS
(
SELECT *
FROM Orders
WHERE TotalAmount>1000
)

SELECT *
FROM HighOrders;
---------------------------------------------------------------


CREATE TABLE Employees
(
    EmployeeId INT PRIMARY KEY,
    EmployeeName VARCHAR(100),
    ManagerId INT NULL,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);


INSERT INTO Employees
VALUES
(1,'John',NULL,'Management',120000),
(2,'David',1,'IT',90000),
(3,'Alice',1,'HR',85000),
(4,'Chris',2,'IT',70000),
(5,'Emma',2,'IT',65000),
(6,'Sophia',3,'HR',60000),
(7,'Michael',2,'IT',75000),
(8,'Daniel',4,'IT',55000),
(9,'Olivia',4,'IT',50000),
(10,'James',5,'IT',45000);



select * from Employees

SELECT
    EmployeeId,
    EmployeeName,
    ManagerId,
    1 AS Level
FROM Employees
WHERE ManagerId IS NULL
Go
---------------------------------------------------------

WITH EmployeeHierarchy AS
(
SELECT *
FROM Employees
WHERE ManagerId IS NULL

UNION ALL

SELECT
e.*
FROM Employees e
INNER JOIN EmployeeHierarchy h
ON e.ManagerId=h.EmployeeId
)

SELECT *
FROM EmployeeHierarchy;

WITH EmployeeHierarchy AS
(
    SELECT
        EmployeeId,
        EmployeeName,
        ManagerId,
        1 AS Level
    FROM Employees
    WHERE ManagerId IS NULL

    UNION ALL

    SELECT
        e.EmployeeId,
        e.EmployeeName,
        e.ManagerId,
        h.Level + 1
    FROM Employees e
    INNER JOIN EmployeeHierarchy h
        ON e.ManagerId = h.EmployeeId
)
SELECT *
FROM EmployeeHierarchy
ORDER BY Level, EmployeeId;