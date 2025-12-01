-- 1. Membuat Tabel DimBranch
CREATE TABLE DimBranch (
    BranchID INT NOT NULL,
    BranchName VARCHAR(50),
    BranchLocation VARCHAR(100),
    CONSTRAINT PK_DimBranch PRIMARY KEY (BranchID)
);

-- 2. Membuat Tabel DimCustomer
CREATE TABLE DimCustomer (
    CustomerID INT NOT NULL,
    CustomerName VARCHAR(100),
    Address VARCHAR(255),
    CityName VARCHAR(100),
    StateName VARCHAR(100),
    Age INT,
    Gender VARCHAR(10),
    Email VARCHAR(100),
    CONSTRAINT PK_DimCustomer PRIMARY KEY (CustomerID)
);

-- 3. Membuat Tabel DimAccount
CREATE TABLE DimAccount (
    AccountID INT NOT NULL,
    CustomerID INT NOT NULL,
    AccountType VARCHAR(50),
    Balance INT, 
    DateOpened DATETIME,
    Status VARCHAR(50),
    CONSTRAINT PK_DimAccount PRIMARY KEY (AccountID),
    CONSTRAINT FK_DimAccount_DimCustomer FOREIGN KEY (CustomerID) REFERENCES DimCustomer(CustomerID)
);

-- 4. Membuat Tabel FactTransaction
CREATE TABLE FactTransaction (
    TransactionID INT NOT NULL,
    AccountID INT NOT NULL,
    BranchID INT, 
    TransactionDate DATETIME,
    Amount BIGINT,
    TransactionType VARCHAR(50),
    CONSTRAINT PK_FactTransaction PRIMARY KEY (TransactionID),
    CONSTRAINT FK_FactTransaction_DimAccount FOREIGN KEY (AccountID) REFERENCES DimAccount(AccountID),
    CONSTRAINT FK_FactTransaction_DimBranch FOREIGN KEY (BranchID) REFERENCES DimBranch(BranchID)
);