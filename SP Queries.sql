----SP-----
--Go
--CREATE PROCEDURE spGetCustomers
--AS
--BEGIN

--SELECT *
--FROM Customers;

--END
--Go

--exec spGetCustomers
Go
--- SP with Input Parameter

--CREATE PROCEDURE spGetCustomerIn
--@CustomerId INT

--AS

--BEGIN

--SELECT *
--FROM Customers
--WHERE CustomerId=@CustomerId;

--END

--exec spGetCustomerIn 3;

----- SP with in out perameteres

--CREATE PROCEDURE spCountOrdersInOut

--@CustomerId INT,

--@Total INT OUTPUT

--AS

--BEGIN

--SELECT @Total=COUNT(*)

--FROM Orders

--WHERE CustomerId=@CustomerId;

--END

--GO 

--DECLARE @Count INT;
--EXEC spCountOrdersInOut
--1,
--@Count OUTPUT;

--SELECT @Count;


--- Multiple results set

CREATE PROCEDURE spDashboard
AS
BEGIN

SELECT * FROM Customers;

SELECT * FROM Orders;

END

Exec spDashboard