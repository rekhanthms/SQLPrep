CREATE OR ALTER PROCEDURE spTransferMoney
(
    @FromAccount INT,
    @ToAccount INT,
    @Amount DECIMAL(18,2)
)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    DECLARE @Balance DECIMAL(18,2);

    BEGIN TRY

        -----------------------------------------
        -- Validation 1 : Amount
        -----------------------------------------
        IF @Amount <= 0
        BEGIN
            THROW 50001, 'Transfer amount should be greater than zero.', 1;
        END

        -----------------------------------------
        -- Validation 2 : Sender Account Exists
        -----------------------------------------
        IF NOT EXISTS
        (
            SELECT 1
            FROM Accounts
            WHERE AccountId = @FromAccount
        )
        BEGIN
            THROW 50002, 'Sender account does not exist.', 1;
        END

        -----------------------------------------
        -- Validation 3 : Receiver Account Exists
        -----------------------------------------
        IF NOT EXISTS
        (
            SELECT 1
            FROM Accounts
            WHERE AccountId = @ToAccount
        )
        BEGIN
            THROW 50003, 'Receiver account does not exist.', 1;
        END

        -----------------------------------------
        -- Validation 4 : Sender Account Active
        -----------------------------------------
        IF EXISTS
        (
            SELECT 1
            FROM Accounts
            WHERE AccountId = @FromAccount
            AND Status <> 'Active'
        )
        BEGIN
            THROW 50004, 'Sender account is not active.', 1;
        END

        -----------------------------------------
        -- Validation 5 : Receiver Account Active
        -----------------------------------------
        IF EXISTS
        (
            SELECT 1
            FROM Accounts
            WHERE AccountId = @ToAccount
            AND Status <> 'Active'
        )
        BEGIN
            THROW 50005, 'Receiver account is not active.', 1;
        END

        -----------------------------------------
        -- Begin Transaction
        -----------------------------------------
        BEGIN TRANSACTION;

        -----------------------------------------
        -- Get Sender Balance
        -----------------------------------------
        SELECT @Balance = Balance
        FROM Accounts
        WHERE AccountId = @FromAccount;

        -----------------------------------------
        -- Validation 6 : Balance Check
        -----------------------------------------
        IF @Balance < @Amount
        BEGIN
            THROW 50006, 'Insufficient balance.', 1;
        END

        -----------------------------------------
        -- Debit Sender
        -----------------------------------------
        UPDATE Accounts
        SET Balance = Balance - @Amount
        WHERE AccountId = @FromAccount;

        -----------------------------------------
        -- Credit Receiver
        -----------------------------------------
        UPDATE Accounts
        SET Balance = Balance + @Amount
        WHERE AccountId = @ToAccount;

        -----------------------------------------
        -- Sender Transaction
        -----------------------------------------
        INSERT INTO Transactions
        (
            AccountId,
            TransactionType,
            Amount,
            Remarks
        )
        VALUES
        (
            @FromAccount,
            'Transfer',
            @Amount,
            CONCAT('Transferred to Account ', @ToAccount)
        );

        -----------------------------------------
        -- Receiver Transaction
        -----------------------------------------
        INSERT INTO Transactions
        (
            AccountId,
            TransactionType,
            Amount,
            Remarks
        )
        VALUES
        (
            @ToAccount,
            'Deposit',
            @Amount,
            CONCAT('Received from Account ', @FromAccount)
        );

        -----------------------------------------
        -- Commit
        -----------------------------------------
        COMMIT TRANSACTION;

        SELECT
            'SUCCESS' AS Status,
            'Money transferred successfully.' AS Message;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SELECT
            ERROR_NUMBER() AS ErrorNumber,
            ERROR_SEVERITY() AS Severity,
            ERROR_STATE() AS State,
            ERROR_PROCEDURE() AS ProcedureName,
            ERROR_LINE() AS ErrorLine,
            ERROR_MESSAGE() AS ErrorMessage;

    END CATCH

END;
GO