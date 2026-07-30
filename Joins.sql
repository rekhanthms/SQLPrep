CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    City VARCHAR(50)
);

INSERT INTO Customers VALUES
(1,'John','New York'),
(2,'Alice','Chicago'),
(3,'Bob','Dallas'),
(4,'David','Boston'),
(5,'Emma','Seattle'),
(6,'Chris','Miami');

CREATE TABLE Orders
(
    OrderId INT PRIMARY KEY,
    CustomerId INT,
    OrderDate DATE,
    TotalAmount DECIMAL(10,2)
);
INSERT INTO Orders VALUES
(101,1,'2024-01-10',500),
(102,1,'2024-02-15',1200),
(103,2,'2024-01-25',750),
(104,3,'2024-03-20',1500),
(105,3,'2024-04-18',800),
(106,7,'2024-05-10',1000);

CREATE TABLE Products
(
    ProductId INT PRIMARY KEY,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2)
);
INSERT INTO Products VALUES
(1,'Laptop',800),
(2,'Mouse',20),
(3,'Keyboard',40),
(4,'Monitor',200),
(5,'Headphone',100);

CREATE TABLE OrderDetails
(
    OrderDetailId INT PRIMARY KEY,
    OrderId INT,
    ProductId INT,
    Quantity INT
);
INSERT INTO OrderDetails VALUES
(1,101,1,1),
(2,101,2,2),
(3,102,3,1),
(4,103,4,2),
(5,104,5,1),
(6,105,1,2),
(7,110,2,3);

CREATE TABLE Payments
(
    PaymentId INT PRIMARY KEY,
    OrderId INT,
    PaymentMode VARCHAR(30),
    Amount DECIMAL(10,2)
);
INSERT INTO Payments VALUES
(1,101,'Card',500),
(2,102,'UPI',1200),
(3,104,'Cash',1500),
(4,111,'Card',700);