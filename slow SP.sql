


use BankingDB
Go
CREATE OR ALTER PROCEDURE spCustomerTransactionReport
(
    @CustomerId INT = NULL,
    @FromDate DATE = NULL,
    @ToDate DATE = NULL
)
AS
BEGIN

    SELECT
        c.CustomerId,
        c.FirstName,
        c.LastName,
        b.BranchName,
        a.AccountNumber,
        a.AccountType,
        a.Balance,
        t.TransactionId,
        t.TransactionType,
        t.Amount,
        t.TransactionDate,
        t.Remarks
    FROM Customers c
        INNER JOIN Accounts a
            ON c.CustomerId = a.CustomerId
        INNER JOIN Transactions t
            ON a.AccountId = t.AccountId
        INNER JOIN Branches b
            ON b.BranchId = a.BranchId
    WHERE
        (@CustomerId IS NULL OR c.CustomerId=@CustomerId)
        AND
        (@FromDate IS NULL OR t.TransactionDate>=@FromDate)
        AND
        (@ToDate IS NULL OR t.TransactionDate<=@ToDate)

    ORDER BY t.TransactionDate DESC;

END
GO


INSERT INTO Transactions
(
AccountId,
TransactionType,
Amount,
Remarks
)
SELECT
TOP (100000)

ABS(CHECKSUM(NEWID()))%5+50001,

CASE ABS(CHECKSUM(NEWID()))%3
WHEN 0 THEN 'Deposit'
WHEN 1 THEN 'Withdrawal'
ELSE 'Transfer'
END,

ABS(CHECKSUM(NEWID()))%10000,

'System Generated'

FROM sys.objects a
CROSS JOIN sys.objects b;

exec spCustomerTransactionReport


set Statistics time on;
set statistics io on;

SELECT COUNT(*) AS CustomerCount
FROM Customers;

SELECT *
FROM Accounts;

SELECT *
FROM Transactions;

DECLARE @i INT = 6;

WHILE @i <= 10000
BEGIN
    INSERT INTO Customers
    (
        FirstName,
        LastName,
        DOB,
        Mobile,
        Address
    )
    VALUES
    (
        CONCAT('Customer', @i),
        'Test',
        CONCAT('customer', @i, '@gmail.com'),
        CONCAT('90000', RIGHT('00000' + CAST(@i AS VARCHAR(5)), 5)),
        'Bangalore'
    );

    SET @i += 1;
END;

