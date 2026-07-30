CREATE DATABASE BankingDB;
GO

USE BankingDB;
GO

CREATE TABLE Branches
(
    BranchId INT PRIMARY KEY IDENTITY(1,1),
    BranchName VARCHAR(100) NOT NULL,
    BranchCode VARCHAR(10) UNIQUE,
    City VARCHAR(50),
    State VARCHAR(50)
);
INSERT INTO Branches
(BranchName, BranchCode, City, State)
VALUES
('MG Road Branch','BLR001','Bangalore','Karnataka'),
('Whitefield Branch','BLR002','Bangalore','Karnataka'),
('Chennai Central','CHE001','Chennai','Tamil Nadu'),
('Hyderabad Main','HYD001','Hyderabad','Telangana');

select * from Branches

CREATE TABLE Customers
(
    CustomerId INT PRIMARY KEY IDENTITY(1001,1),
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DOB DATE,
    Mobile VARCHAR(15),
    Email VARCHAR(100),
    City VARCHAR(50),
    BranchId INT,

    CONSTRAINT FK_Customers_Branch
    FOREIGN KEY (BranchId)
    REFERENCES Branches(BranchId)
);
INSERT INTO Customers
(
FirstName,
LastName,
DOB,
Mobile,
Email,
City,
BranchId
)
VALUES
('John','Smith','1990-01-10','9876543210','john@gmail.com','Bangalore',1),

('Alice','Brown','1995-02-15','9876543211','alice@gmail.com','Bangalore',1),

('David','Wilson','1988-04-25','9876543212','david@gmail.com','Chennai',3),

('Emma','Johnson','1992-08-19','9876543213','emma@gmail.com','Hyderabad',4),

('Chris','Martin','1993-09-22','9876543214','chris@gmail.com','Bangalore',2);


select * from Customers

CREATE TABLE Accounts
(
    AccountId INT PRIMARY KEY IDENTITY(50001,1),
    CustomerId INT NOT NULL,
    AccountNumber VARCHAR(20) UNIQUE NOT NULL,
    AccountType VARCHAR(20)   CHECK(AccountType IN ('Savings','Current')),
    Balance DECIMAL(18,2) NOT NULL,
    OpenDate DATE NOT NULL,
    Status VARCHAR(20)        CHECK(Status IN ('Active','Inactive','Closed')),
    BranchId INT NOT NULL,
    CONSTRAINT FK_Accounts_Customers
        FOREIGN KEY(CustomerId)
        REFERENCES Customers(CustomerId),
    CONSTRAINT FK_Accounts_Branches
        FOREIGN KEY(BranchId)
        REFERENCES Branches(BranchId)
);
INSERT INTO Accounts
(CustomerId,AccountNumber,AccountType,Balance,OpenDate,Status,BranchId)
VALUES
(1001,'SB100001','Savings',25000,'2023-01-10','Active',1),
(1002,'SB100002','Savings',50000,'2023-02-15','Active',1),
(1003,'CA100003','Current',150000,'2022-11-01','Active',3),
(1004,'SB100004','Savings',12000,'2024-01-20','Active',4),
(1005,'SB100005','Savings',8000,'2024-03-18','Inactive',2);

CREATE TABLE Transactions
(
    TransactionId INT PRIMARY KEY IDENTITY(1,1),
    AccountId INT NOT NULL,
    TransactionType VARCHAR(20)   CHECK(TransactionType IN ('Deposit','Withdrawal','Transfer')),
    Amount DECIMAL(18,2) NOT NULL,
    TransactionDate DATETIME NOT NULL
        DEFAULT GETDATE(),
    Remarks VARCHAR(200),
    CONSTRAINT FK_Transactions_Accounts
        FOREIGN KEY(AccountId)
        REFERENCES Accounts(AccountId)
);

INSERT INTO Transactions
(AccountId,TransactionType,Amount,Remarks)
VALUES
(50001,'Deposit',5000,'Salary Credit'),
(50001,'Withdrawal',1000,'ATM Withdrawal'),
(50002,'Deposit',10000,'Cash Deposit'),
(50003,'Withdrawal',25000,'Vendor Payment'),
(50004,'Deposit',15000,'Online Transfer'),
(50005,'Withdrawal',3000,'UPI Payment'),
(50001,'Transfer',2000,'Transfer to Emma');