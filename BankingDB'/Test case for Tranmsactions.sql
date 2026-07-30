
--Test Case 1: Successful Transfer
SELECT
    AccountId,
    AccountNumber,
    Balance,
    Status
FROM Accounts;

EXEC spTransferMoney
    @FromAccount = 50001,
    @ToAccount = 50002,
    @Amount = 1000;
SELECT
    AccountId,
    Balance
FROM Accounts
WHERE AccountId IN (50001,50002);

SELECT *
FROM Transactions
WHERE AccountId IN (50001,50002)
ORDER BY TransactionId DESC;

--Test Case 2: Insufficient Balance

EXEC spTransferMoney
    @FromAccount = 50005,
    @ToAccount = 50002,
    @Amount = 50000;

    SELECT
    AccountId,
    Balance
FROM Accounts
WHERE AccountId IN (50005,50002);