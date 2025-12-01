USE DWH;
GO

CREATE PROCEDURE BalancePerCustomer
    @name VARCHAR(100)
AS
BEGIN
    SELECT
        dc.CustomerName,
        da.AccountType,
        da.Balance,
        -- Menghitung Current Balance
        da.Balance + COALESCE(SUM(CASE
            WHEN ft.TransactionType = 'Deposit' THEN ft.Amount
            ELSE -ft.Amount
        END), 0) AS CurrentBalance
    FROM
        DimAccount da
    JOIN
        DimCustomer dc ON da.CustomerID = dc.CustomerID
    LEFT JOIN
        FactTransaction ft ON da.AccountID = ft.AccountID
    WHERE
        dc.CustomerName LIKE '%' + @name + '%'
        AND da.Status = 'active' -- Filter hanya akun aktif [cite: 54]
    GROUP BY
        dc.CustomerName,
        da.AccountType,
        da.Balance;
END;