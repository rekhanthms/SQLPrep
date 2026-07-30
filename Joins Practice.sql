--Question 1


--Show all customers.

select * from Customers

--show all orders
select * from Orders

--Show customer name and their orders.(Hint: INNER JOIN)
select c.CustomerName, o.OrderId,o.OrderDate from Customers c join Orders o on c.CustomerId=o.CustomerId


--Show all customers even if they haven't placed any order.(Hint: LEFT JOIN)

select c.CustomerId,c.CustomerName, o.OrderId,o.TotalAmount from Customers c left join Orders o on c.CustomerId=o.CustomerId

--Show all orders including those whose customer doesn't exist. Right Join
select c.CustomerId,c.CustomerName, o.OrderId,o.TotalAmount from Customers c right join Orders o on c.CustomerId=o.CustomerId

--Show every customer and every order.

select * from Customers c full join Orders o on c.CustomerId=o.CustomerId


--Customers without orders

select * from Customers c left join orders o on c.CustomerId=o.CustomerId where o.OrderId is null 

--Orders without customers

select * from Customers c right join Orders o on c.CustomerId=o.CustomerId where c.CustomerId is null

--Customer + Order Details

SELECT
    c.CustomerName,
    o.OrderId,
    o.OrderDate,
    o.TotalAmount
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerId = o.CustomerId;


    --Customer + Product + Quantity
--select * from Products
--select * from OrderDetails
select 
    c.CustomerId,c.CustomerName,p.ProductId,p.ProductName,od.Quantity
    from Customers c join Orders o
     on c.CustomerId=o.CustomerId 
     join OrderDetails od 
     on od.OrderId=o.OrderId
     join Products p
     on p.ProductId=od.ProductId

--Joinn all tables 

SELECT
    c.CustomerName,
    o.OrderId,
    p.ProductName,
    od.Quantity,
    pay.PaymentMode,
    pay.Amount
FROM Customers c
INNER JOIN Orders o
ON c.CustomerId = o.CustomerId
INNER JOIN OrderDetails od
ON o.OrderId = od.OrderId
INNER JOIN Products p
ON od.ProductId = p.ProductId
LEFT JOIN Payments pay
ON o.OrderId = pay.OrderId;

--Orders with Payment Status
select * from Products
select * from Orders
select *,
case 
    when p.PaymentId is null then 'Not Paid'
    else 'Paid'
end as Paymentstatus
from Orders o left join Payments p on o.OrderId=p.OrderId


---Production-Level Multi-Join Query (Common in Interviews)This is the kind of query you might encounter in a real .NET application:
SELECT
    c.CustomerName,
    o.OrderId,
    o.OrderDate,
    p.ProductName,
    od.Quantity,
    p.Price,
    od.Quantity * p.Price AS LineTotal,
    pay.PaymentMode,
    CASE
        WHEN pay.PaymentId IS NULL THEN 'Pending'
        ELSE 'Paid'
    END AS PaymentStatus
FROM Customers c
INNER JOIN Orders o
    ON c.CustomerId = o.CustomerId
INNER JOIN OrderDetails od
    ON o.OrderId = od.OrderId
INNER JOIN Products p
    ON od.ProductId = p.ProductId
LEFT JOIN Payments pay
    ON o.OrderId = pay.OrderId
ORDER BY
    c.CustomerName,
    o.OrderDate;
--select * from sys.information_schema.tables

-- Employees Working Under David

