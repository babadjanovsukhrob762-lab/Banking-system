CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    Address VARCHAR(255),
    City VARCHAR(100),
    State VARCHAR(100),
    Country VARCHAR(100),
    ContactNumber VARCHAR(20)
);
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100),
    ManagerID INT
);
CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    BranchID INT,
    FullName VARCHAR(150),
    Position VARCHAR(100),
    Department VARCHAR(100),
    Salary DECIMAL(15,2),
    HireDate DATE,
    Status VARCHAR(50),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(150),
    DOB DATE,
    Email VARCHAR(150),
    PhoneNumber VARCHAR(30),
    Address VARCHAR(255),
    NationalID VARCHAR(50),
    TaxID VARCHAR(50),
    EmploymentStatus VARCHAR(100),
    AnnualIncome DECIMAL(15,2),
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME DEFAULT GETDATE()
);
CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(50),
    Balance DECIMAL(15,2) DEFAULT 0,
    Currency VARCHAR(10),
    Status VARCHAR(50),
    BranchID INT,
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);
CREATE TABLE Transactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(50),
    Amount DECIMAL(15,2),
    Currency VARCHAR(10),
    Date DATETIME DEFAULT GETDATE(),
    Status VARCHAR(50),
    ReferenceNo VARCHAR(100),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);
CREATE TABLE CreditCards (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    CardNumber VARCHAR(20),
    CardType VARCHAR(50),
    CVV VARCHAR(5),
    ExpiryDate DATE,
    LimitAmount DECIMAL(15,2),
    Status VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE CreditCardTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    CardID INT,
    Merchant VARCHAR(150),
    Amount DECIMAL(15,2),
    Currency VARCHAR(10),
    Date DATETIME,
    Status VARCHAR(50),
    FOREIGN KEY (CardID) REFERENCES CreditCards(CardID)
);
CREATE TABLE OnlineBankingUsers (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    Username VARCHAR(100) UNIQUE,
    PasswordHash VARCHAR(255),
    LastLogin DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE BillPayments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    BillerName VARCHAR(150),
    Amount DECIMAL(15,2),
    Date DATETIME,
    Status VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE MobileBankingTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    DeviceID VARCHAR(100),
    AppVersion VARCHAR(20),
    TransactionType VARCHAR(50),
    Amount DECIMAL(15,2),
    Date DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    LoanType VARCHAR(50),
    Amount DECIMAL(15,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(50),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE LoanPayments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    LoanID INT,
    AmountPaid DECIMAL(15,2),
    PaymentDate DATE,
    RemainingBalance DECIMAL(15,2),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);
CREATE TABLE CreditScores (
    CustomerID INT PRIMARY KEY,
    CreditScore INT,
    UpdatedAt DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE DebtCollection (
    DebtID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    AmountDue DECIMAL(15,2),
    DueDate DATE,
    CollectorAssigned VARCHAR(150),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE KYC (
    KYCID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    DocumentType VARCHAR(50),
    DocumentNumber VARCHAR(100),
    VerifiedBy VARCHAR(150),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE FraudDetection (
    FraudID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    TransactionID INT,
    RiskLevel VARCHAR(50),
    ReportedDate DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE AMLCases (
    CaseID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    CaseType VARCHAR(100),
    Status VARCHAR(50),
    InvestigatorID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (InvestigatorID) REFERENCES Employees(EmployeeID)
);
CREATE TABLE RegulatoryReports (
    ReportID INT IDENTITY(1,1) PRIMARY KEY,
    ReportType VARCHAR(100),
    SubmissionDate DATE
);
CREATE TABLE Salaries (
    SalaryID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    BaseSalary DECIMAL(15,2),
    Bonus DECIMAL(15,2),
    Deductions DECIMAL(15,2),
    PaymentDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
CREATE TABLE EmployeeAttendance (
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT,
    CheckInTime DATETIME,
    CheckOutTime DATETIME,
    TotalHours DECIMAL(5,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
CREATE TABLE Investments (
    InvestmentID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    InvestmentType VARCHAR(50),
    Amount DECIMAL(15,2),
    ROI DECIMAL(5,2),
    MaturityDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE StockTradingAccounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    BrokerageFirm VARCHAR(150),
    TotalInvested DECIMAL(15,2),
    CurrentValue DECIMAL(15,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE ForeignExchange (
    FXID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    CurrencyPair VARCHAR(20),
    ExchangeRate DECIMAL(10,4),
    AmountExchanged DECIMAL(15,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE InsurancePolicies (
    PolicyID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    InsuranceType VARCHAR(100),
    PremiumAmount DECIMAL(15,2),
    CoverageAmount DECIMAL(15,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE Claims (
    ClaimID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    ClaimAmount DECIMAL(15,2),
    Status VARCHAR(50),
    FiledDate DATE,
    FOREIGN KEY (PolicyID) REFERENCES InsurancePolicies(PolicyID)
);
CREATE TABLE UserAccessLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    ActionType VARCHAR(100),
    Timestamp DATETIME,
    FOREIGN KEY (UserID) REFERENCES OnlineBankingUsers(UserID)
);
CREATE TABLE CyberSecurityIncidents (
    IncidentID INT IDENTITY(1,1) PRIMARY KEY,
    AffectedSystem VARCHAR(150),
    ReportedDate DATE,
    ResolutionStatus VARCHAR(50)
);
CREATE TABLE Merchants (
    MerchantID INT IDENTITY(1,1) PRIMARY KEY,
    MerchantName VARCHAR(150),
    Industry VARCHAR(100),
    Location VARCHAR(150),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE MerchantTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    MerchantID INT,
    Amount DECIMAL(15,2),
    PaymentMethod VARCHAR(50),
    Date DATETIME,
    FOREIGN KEY (MerchantID) REFERENCES Merchants(MerchantID)
);

;WITH Numbers AS (
    SELECT TOP (300) 
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Branches (
    BranchName,
    Address,
    City,
    State,
    Country,
    ContactNumber
)
SELECT
    'Branch ' + CAST(n AS VARCHAR),
    'Street ' + CAST(n AS VARCHAR) + ', Building ' + CAST(n AS VARCHAR),
    CASE WHEN n % 5 = 0 THEN 'New York'
         WHEN n % 5 = 1 THEN 'London'
         WHEN n % 5 = 2 THEN 'Berlin'
         WHEN n % 5 = 3 THEN 'Tashkent'
         ELSE 'Tokyo' END,
    CASE WHEN n % 5 = 0 THEN 'NY'
         WHEN n % 5 = 1 THEN 'England'
         WHEN n % 5 = 2 THEN 'Berlin State'
         WHEN n % 5 = 3 THEN 'Tashkent Region'
         ELSE 'Tokyo Prefecture' END,
    CASE WHEN n % 5 = 0 THEN 'USA'
         WHEN n % 5 = 1 THEN 'UK'
         WHEN n % 5 = 2 THEN 'Germany'
         WHEN n % 5 = 3 THEN 'Uzbekistan'
         ELSE 'Japan' END,
    '+100000' + RIGHT('0000' + CAST(n AS VARCHAR), 4)
FROM Numbers;

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Departments (DepartmentName, ManagerID)
SELECT
    'Department ' + CAST(n AS VARCHAR),
    ABS(CHECKSUM(NEWID())) % 1000 + 1   -- случайный ManagerID от 1 до 1000
FROM Numbers;

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
),
BranchesCTE AS (
    SELECT BranchID,
           ROW_NUMBER() OVER (ORDER BY BranchID) AS rn
    FROM Branches
)
INSERT INTO Employees (
    BranchID,
    FullName,
    Position,
    Department,
    Salary,
    HireDate,
    Status
)
SELECT
    b.BranchID,
    'Employee ' + CAST(n.n AS VARCHAR),

    CASE 
        WHEN n.n % 5 = 0 THEN 'Manager'
        WHEN n.n % 5 = 1 THEN 'Accountant'
        WHEN n.n % 5 = 2 THEN 'IT Specialist'
        WHEN n.n % 5 = 3 THEN 'HR Specialist'
        ELSE 'Cashier'
    END,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Finance'
        WHEN n.n % 4 = 1 THEN 'IT'
        WHEN n.n % 4 = 2 THEN 'HR'
        ELSE 'Operations'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 9000 + 1000) AS DECIMAL(15,2)),

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 2000), GETDATE()),

    CASE 
        WHEN n.n % 3 = 0 THEN 'Active'
        WHEN n.n % 3 = 1 THEN 'On Leave'
        ELSE 'Resigned'
    END
FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 BranchID
    FROM Branches
    ORDER BY NEWID()
) b;

 ;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Customers (
    FullName,
    DOB,
    Email,
    PhoneNumber,
    Address,
    NationalID,
    TaxID,
    EmploymentStatus,
    AnnualIncome,
    CreatedAt,
    UpdatedAt
)
SELECT
    'Customer ' + CAST(n AS VARCHAR),

    -- ƒата рождени€ (возраст 20Ц65 лет)
    DATEADD(YEAR, - (20 + ABS(CHECKSUM(NEWID())) % 45), GETDATE()),

    'customer' + CAST(n AS VARCHAR) + '@gmail.com',

    '+99890' + RIGHT('0000000' + CAST(n AS VARCHAR), 7),

    'Street ' + CAST(n AS VARCHAR) + ', House ' + CAST(n AS VARCHAR),

    'NID' + RIGHT('00000000' + CAST(n AS VARCHAR), 8),

    'TAX' + RIGHT('00000000' + CAST(n AS VARCHAR), 8),

    CASE 
        WHEN n % 4 = 0 THEN 'Employed'
        WHEN n % 4 = 1 THEN 'Self-Employed'
        WHEN n % 4 = 2 THEN 'Unemployed'
        ELSE 'Student'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 90000 + 10000) AS DECIMAL(15,2)), -- доход 10kЦ100k

    GETDATE(),
    GETDATE()
FROM Numbers;
-------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Accounts (
    CustomerID,
    AccountType,
    Balance,
    Currency,
    Status,
    BranchID,
    CreatedDate
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 3 = 0 THEN 'Savings'
        WHEN n.n % 3 = 1 THEN 'Checking'
        ELSE 'Business'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 50000) AS DECIMAL(15,2)), -- баланс 0Ц50000

    CASE 
        WHEN n.n % 3 = 0 THEN 'USD'
        WHEN n.n % 3 = 1 THEN 'EUR'
        ELSE 'UZS'
    END,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Active'
        WHEN n.n % 4 = 1 THEN 'Blocked'
        ELSE 'Closed'
    END,

    b.BranchID,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 1000), GETDATE())

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c
CROSS APPLY (
    SELECT TOP 1 BranchID
    FROM Branches
    ORDER BY NEWID()
) b;

----------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Transactions (
    AccountID,
    TransactionType,
    Amount,
    Currency,
    Date,
    Status,
    ReferenceNo
)
SELECT
    a.AccountID,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Deposit'
        WHEN n.n % 4 = 1 THEN 'Withdrawal'
        WHEN n.n % 4 = 2 THEN 'Transfer'
        ELSE 'Payment'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 10000 + 10) AS DECIMAL(15,2)), -- 10Ц10010

    CASE 
        WHEN n.n % 3 = 0 THEN 'USD'
        WHEN n.n % 3 = 1 THEN 'EUR'
        ELSE 'UZS'
    END,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE()),

    CASE 
        WHEN n.n % 5 = 0 THEN 'Pending'
        WHEN n.n % 5 = 1 THEN 'Failed'
        ELSE 'Completed'
    END,

    'REF' + CAST(ABS(CHECKSUM(NEWID())) AS VARCHAR)

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 AccountID
    FROM Accounts
    ORDER BY NEWID()
) a;

----------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO CreditCards (
    CustomerID,
    CardNumber,
    CardType,
    CVV,
    ExpiryDate,
    LimitAmount,
    Status
)
SELECT
    c.CustomerID,

    -- √енераци€ 16-значного номера карты
    LEFT(
        CAST(ABS(CHECKSUM(NEWID())) AS VARCHAR(20)) +
        CAST(ABS(CHECKSUM(NEWID())) AS VARCHAR(20)),
        16
    ),

    CASE 
        WHEN n.n % 3 = 0 THEN 'Visa'
        WHEN n.n % 3 = 1 THEN 'MasterCard'
        ELSE 'Humo'
    END,

    RIGHT('000' + CAST(ABS(CHECKSUM(NEWID())) % 1000 AS VARCHAR), 3),

    DATEADD(YEAR, (ABS(CHECKSUM(NEWID())) % 5) + 1, GETDATE()),

    CAST((ABS(CHECKSUM(NEWID())) % 20000 + 1000) AS DECIMAL(15,2)), -- лимит 1000Ц21000

    CASE 
        WHEN n.n % 4 = 0 THEN 'Blocked'
        WHEN n.n % 4 = 1 THEN 'Expired'
        ELSE 'Active'
    END

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

--------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO CreditCardTransactions (
    CardID,
    Merchant,
    Amount,
    Currency,
    Date,
    Status
)
SELECT
    c.CardID,

    CASE 
        WHEN n.n % 5 = 0 THEN 'Amazon'
        WHEN n.n % 5 = 1 THEN 'Walmart'
        WHEN n.n % 5 = 2 THEN 'Apple Store'
        WHEN n.n % 5 = 3 THEN 'Local Market'
        ELSE 'Booking.com'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 5000 + 5) AS DECIMAL(15,2)), -- 5Ц5005

    CASE 
        WHEN n.n % 3 = 0 THEN 'USD'
        WHEN n.n % 3 = 1 THEN 'EUR'
        ELSE 'UZS'
    END,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE()),

    CASE 
        WHEN n.n % 6 = 0 THEN 'Declined'
        WHEN n.n % 6 = 1 THEN 'Pending'
        ELSE 'Completed'
    END

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CardID
    FROM CreditCards
    ORDER BY NEWID()
) c;

------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO OnlineBankingUsers (
    CustomerID,
    Username,
    PasswordHash,
    LastLogin
)
SELECT
    c.CustomerID,

    'user' + CAST(n.n AS VARCHAR),

    -- ѕростейший хеш (дл€ примера, в реальном проекте использовать HASHBYTES или bcrypt)
    CONVERT(VARCHAR(255), HASHBYTES('SHA2_256', 'password' + CAST(n.n AS VARCHAR)), 2),

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 180), GETDATE()) -- последние 180 дней

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

-------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO BillPayments (
    CustomerID,
    BillerName,
    Amount,
    Date,
    Status
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 5 = 0 THEN 'Electricity Company'
        WHEN n.n % 5 = 1 THEN 'Water Utility'
        WHEN n.n % 5 = 2 THEN 'Internet Provider'
        WHEN n.n % 5 = 3 THEN 'Gas Company'
        ELSE 'Mobile Operator'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 2000 + 50) AS DECIMAL(15,2)), -- 50Ц2050

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE()), -- последние 365 дней

    CASE 
        WHEN n.n % 4 = 0 THEN 'Pending'
        WHEN n.n % 4 = 1 THEN 'Failed'
        ELSE 'Completed'
    END

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;
---------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO MobileBankingTransactions (
    CustomerID,
    DeviceID,
    AppVersion,
    TransactionType,
    Amount,
    Date
)
SELECT
    c.CustomerID,

    'Device-' + CAST(n.n AS VARCHAR),  -- уникальный DeviceID

    CASE 
        WHEN n.n % 3 = 0 THEN '1.0.5'
        WHEN n.n % 3 = 1 THEN '1.1.2'
        ELSE '1.2.0'
    END,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Transfer'
        WHEN n.n % 4 = 1 THEN 'Bill Payment'
        WHEN n.n % 4 = 2 THEN 'Top-up'
        ELSE 'Balance Check'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 5000 + 10) AS DECIMAL(15,2)),  -- 10Ц5010

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE())  -- за последний год

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

--------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Loans (
    CustomerID,
    LoanType,
    Amount,
    InterestRate,
    StartDate,
    EndDate,
    Status
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Personal Loan'
        WHEN n.n % 4 = 1 THEN 'Home Loan'
        WHEN n.n % 4 = 2 THEN 'Car Loan'
        ELSE 'Business Loan'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 50000 + 5000) AS DECIMAL(15,2)),  -- 5kЦ55k

    CAST((ABS(CHECKSUM(NEWID())) % 15 + 5) AS DECIMAL(5,2)),  -- 5%Ц20%

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 1000), GETDATE()),

    DATEADD(DAY, (ABS(CHECKSUM(NEWID())) % 3650), GETDATE()),  -- срок до 10 лет

    CASE 
        WHEN n.n % 4 = 0 THEN 'Active'
        WHEN n.n % 4 = 1 THEN 'Closed'
        WHEN n.n % 4 = 2 THEN 'Defaulted'
        ELSE 'Pending'
    END

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

-----------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO LoanPayments (
    LoanID,
    AmountPaid,
    PaymentDate,
    RemainingBalance
)
SELECT
    l.LoanID,

    CAST((ABS(CHECKSUM(NEWID())) % 5000 + 100) AS DECIMAL(15,2)), -- сумма оплаты 100Ц5100

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE()), -- дата за последний год

    CAST((ABS(CHECKSUM(NEWID())) % 50000 + 0) AS DECIMAL(15,2)) -- остаток 0Ц50 000

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 LoanID
    FROM Loans
    ORDER BY NEWID()
) l;

--------------------------------------

INSERT INTO CreditScores (CustomerID, CreditScore, UpdatedAt)
SELECT
    CustomerID,
    ABS(CHECKSUM(NEWID())) % 551 + 300,  -- диапазон 300Ц850
    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE())
FROM Customers
WHERE CustomerID NOT IN (SELECT CustomerID FROM CreditScores);

-------------------------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO DebtCollection (
    CustomerID,
    AmountDue,
    DueDate,
    CollectorAssigned
)
SELECT
    c.CustomerID,

    CAST((ABS(CHECKSUM(NEWID())) % 5000 + 100) AS DECIMAL(15,2)), -- сумма долга 100Ц5100

    DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 180, GETDATE()), -- срок погашени€ в следующие 180 дней

    CASE 
        WHEN n.n % 5 = 0 THEN 'Collector A'
        WHEN n.n % 5 = 1 THEN 'Collector B'
        WHEN n.n % 5 = 2 THEN 'Collector C'
        WHEN n.n % 5 = 3 THEN 'Collector D'
        ELSE 'Collector E'
    END

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

-------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO KYC (
    CustomerID,
    DocumentType,
    DocumentNumber,
    VerifiedBy
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 3 = 0 THEN 'Passport'
        WHEN n.n % 3 = 1 THEN 'ID Card'
        ELSE 'Driver License'
    END,

    'DOC' + RIGHT('00000000' + CAST(ABS(CHECKSUM(NEWID())) % 100000000 AS VARCHAR), 8),

    CASE 
        WHEN n.n % 4 = 0 THEN 'Verifier A'
        WHEN n.n % 4 = 1 THEN 'Verifier B'
        WHEN n.n % 4 = 2 THEN 'Verifier C'
        ELSE 'Verifier D'
    END

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

--------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO FraudDetection (
    CustomerID,
    TransactionID,
    RiskLevel,
    ReportedDate
)
SELECT
    c.CustomerID,

    t.TransactionID,  -- берЄм случайную существующую транзакцию

    CASE 
        WHEN n.n % 5 = 0 THEN 'High'
        WHEN n.n % 5 = 1 THEN 'Medium'
        WHEN n.n % 5 = 2 THEN 'Low'
        WHEN n.n % 5 = 3 THEN 'Critical'
        ELSE 'Alert'
    END,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 180), GETDATE()) -- за последние 180 дней

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c
CROSS APPLY (
    SELECT TOP 1 TransactionID
    FROM Transactions
    ORDER BY NEWID()
) t;

--------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO AMLCases (
    CustomerID,
    CaseType,
    Status,
    InvestigatorID
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 3 = 0 THEN 'Suspicious Transaction'
        WHEN n.n % 3 = 1 THEN 'Structuring Alert'
        ELSE 'High-Risk Customer'
    END,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Open'
        WHEN n.n % 4 = 1 THEN 'Under Investigation'
        WHEN n.n % 4 = 2 THEN 'Closed'
        ELSE 'Escalated'
    END,

    e.EmployeeID

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c
CROSS APPLY (
    SELECT TOP 1 EmployeeID
    FROM Employees
    WHERE Position LIKE '%Manager%' OR Position LIKE '%IT%' OR Position LIKE '%HR%' -- условные следователи
    ORDER BY NEWID()
) e;

---------------------------------------------------------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO AMLCases (
    CustomerID,
    CaseType,
    Status,
    InvestigatorID
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 3 = 0 THEN 'Suspicious Transaction'
        WHEN n.n % 3 = 1 THEN 'Structuring Alert'
        ELSE 'High-Risk Customer'
    END,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Open'
        WHEN n.n % 4 = 1 THEN 'Under Investigation'
        WHEN n.n % 4 = 2 THEN 'Closed'
        ELSE 'Escalated'
    END,

    e.EmployeeID

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c
CROSS APPLY (
    SELECT TOP 1 EmployeeID
    FROM Employees
    WHERE Position LIKE '%Manager%' OR Position LIKE '%IT%' OR Position LIKE '%HR%' -- условные следователи
    ORDER BY NEWID()
) e;

----------------------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO RegulatoryReports (
    ReportType,
    SubmissionDate
)
SELECT
    CASE 
        WHEN n.n % 4 = 0 THEN 'AML Report'
        WHEN n.n % 4 = 1 THEN 'KYC Compliance'
        WHEN n.n % 4 = 2 THEN 'Fraud Analysis'
        ELSE 'Financial Statement'
    END,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE()) -- за последний год

FROM Numbers n;

---------------------------------------------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Salaries (
    EmployeeID,
    BaseSalary,
    Bonus,
    Deductions,
    PaymentDate
)
SELECT
    e.EmployeeID,

    CAST((ABS(CHECKSUM(NEWID())) % 9000 + 1000) AS DECIMAL(15,2)),  -- BaseSalary 1000Ц10000

    CAST((ABS(CHECKSUM(NEWID())) % 2000) AS DECIMAL(15,2)),          -- Bonus 0Ц2000

    CAST((ABS(CHECKSUM(NEWID())) % 1000) AS DECIMAL(15,2)),          -- Deductions 0Ц1000

    DATEADD(MONTH, -(ABS(CHECKSUM(NEWID())) % 12), GETDATE())        -- за последние 12 мес€цев

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 EmployeeID
    FROM Employees
    ORDER BY NEWID()
) e;

----------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO EmployeeAttendance (
    EmployeeID,
    CheckInTime,
    CheckOutTime,
    TotalHours
)
SELECT
    e.EmployeeID,

    -- CheckInTime: за последние 30 дней, между 8:00Ц10:00
    DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 120,
        DATEADD(HOUR, 8, DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 30), CAST(GETDATE() AS DATETIME)))
    ),

    -- CheckOutTime: через 8Ц10 часов после прихода, с минутами
    DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 60,
        DATEADD(HOUR, 8 + ABS(CHECKSUM(NEWID())) % 3,
            DATEADD(MINUTE, ABS(CHECKSUM(NEWID())) % 60,
                DATEADD(HOUR, 8, DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 30), CAST(GETDATE() AS DATETIME)))
            )
        )
    ),

    -- TotalHours: 8Ц10 часов с дробной частью минут
    CAST(8 + ABS(CHECKSUM(NEWID())) % 3 + (ABS(CHECKSUM(NEWID())) % 60)/60.0 AS DECIMAL(5,2))

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 EmployeeID
    FROM Employees
    ORDER BY NEWID()
) e;

------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Investments (
    CustomerID,
    InvestmentType,
    Amount,
    ROI,
    MaturityDate
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Stocks'
        WHEN n.n % 4 = 1 THEN 'Bonds'
        WHEN n.n % 4 = 2 THEN 'Mutual Funds'
        ELSE 'Real Estate'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 50000 + 1000) AS DECIMAL(15,2)),  -- сумма 1kЦ51k

    CAST((ABS(CHECKSUM(NEWID())) % 15 + 2) AS DECIMAL(5,2)),          -- ROI 2%Ц16%

    DATEADD(DAY, ABS(CHECKSUM(NEWID())) % 1825, GETDATE())             -- срок до 5 лет

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO StockTradingAccounts (
    CustomerID,
    BrokerageFirm,
    TotalInvested,
    CurrentValue
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Brokerage A'
        WHEN n.n % 4 = 1 THEN 'Brokerage B'
        WHEN n.n % 4 = 2 THEN 'Brokerage C'
        ELSE 'Brokerage D'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 50000 + 1000) AS DECIMAL(15,2)),  -- сумма инвестиций 1kЦ51k

    CAST((ABS(CHECKSUM(NEWID())) % 60000 + 1000) AS DECIMAL(15,2))   -- текуща€ стоимость 1kЦ61k

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO ForeignExchange (
    CustomerID,
    CurrencyPair,
    ExchangeRate,
    AmountExchanged
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 4 = 0 THEN 'USD/EUR'
        WHEN n.n % 4 = 1 THEN 'USD/GBP'
        WHEN n.n % 4 = 2 THEN 'EUR/GBP'
        ELSE 'USD/JPY'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 20000 + 8000)/10000.0 AS DECIMAL(10,4)),  -- курс 0.8000Ц2.7999

    CAST((ABS(CHECKSUM(NEWID())) % 50000 + 100) AS DECIMAL(15,2))             -- сумма 100Ц50 100

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

--------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO InsurancePolicies (
    CustomerID,
    InsuranceType,
    PremiumAmount,
    CoverageAmount
)
SELECT
    c.CustomerID,

    CASE 
        WHEN n.n % 4 = 0 THEN 'Life'
        WHEN n.n % 4 = 1 THEN 'Health'
        WHEN n.n % 4 = 2 THEN 'Auto'
        ELSE 'Property'
    END,

    CAST((ABS(CHECKSUM(NEWID())) % 5000 + 100) AS DECIMAL(15,2)),       -- Premium 100Ц5100

    CAST((ABS(CHECKSUM(NEWID())) % 100000 + 5000) AS DECIMAL(15,2))     -- Coverage 5kЦ105k

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

--------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Claims (
    PolicyID,
    ClaimAmount,
    Status,
    FiledDate
)
SELECT
    p.PolicyID,

    CAST((ABS(CHECKSUM(NEWID())) % 50000 + 500) AS DECIMAL(15,2)),  -- сумма 500Ц50 500

    CASE 
        WHEN n.n % 4 = 0 THEN 'Pending'
        WHEN n.n % 4 = 1 THEN 'Approved'
        WHEN n.n % 4 = 2 THEN 'Rejected'
        ELSE 'Under Review'
    END,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE())          -- за последний год

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 PolicyID
    FROM InsurancePolicies
    ORDER BY NEWID()
) p;

-------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO UserAccessLogs (
    UserID,
    ActionType,
    Timestamp
)
SELECT
    u.UserID,

    CASE 
        WHEN n.n % 5 = 0 THEN 'Login'
        WHEN n.n % 5 = 1 THEN 'Logout'
        WHEN n.n % 5 = 2 THEN 'Password Change'
        WHEN n.n % 5 = 3 THEN 'Funds Transfer'
        ELSE 'Profile Update'
    END,

    DATEADD(MINUTE, -(ABS(CHECKSUM(NEWID())) % 10000), GETDATE())  -- случайные действи€ за последние ~7 дней

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 UserID
    FROM OnlineBankingUsers
    ORDER BY NEWID()
) u;

----------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO CyberSecurityIncidents (
    AffectedSystem,
    ReportedDate,
    ResolutionStatus
)
SELECT
    CASE 
        WHEN n.n % 4 = 0 THEN 'Online Banking System'
        WHEN n.n % 4 = 1 THEN 'Mobile App'
        WHEN n.n % 4 = 2 THEN 'ATM Network'
        ELSE 'Internal Server'
    END,

    DATEADD(DAY, -(ABS(CHECKSUM(NEWID())) % 365), GETDATE()),  -- за последний год

    CASE 
        WHEN n.n % 3 = 0 THEN 'Resolved'
        WHEN n.n % 3 = 1 THEN 'In Progress'
        ELSE 'Pending'
    END

FROM Numbers n;

---------------------------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO Merchants (
    MerchantName,
    Industry,
    Location,
    CustomerID
)
SELECT
    'Merchant ' + CAST(n.n AS VARCHAR(10)),

    CASE 
        WHEN n.n % 4 = 0 THEN 'Retail'
        WHEN n.n % 4 = 1 THEN 'Food & Beverage'
        WHEN n.n % 4 = 2 THEN 'Electronics'
        ELSE 'Services'
    END,

    CASE 
        WHEN n.n % 5 = 0 THEN 'New York'
        WHEN n.n % 5 = 1 THEN 'Los Angeles'
        WHEN n.n % 5 = 2 THEN 'Chicago'
        WHEN n.n % 5 = 3 THEN 'Houston'
        ELSE 'San Francisco'
    END,

    c.CustomerID

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 CustomerID
    FROM Customers
    ORDER BY NEWID()
) c;

-----------------------------

;WITH Numbers AS (
    SELECT TOP (300)
        ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS n
    FROM sys.objects
)
INSERT INTO MerchantTransactions (
    MerchantID,
    Amount,
    PaymentMethod,
    Date
)
SELECT
    m.MerchantID,

    CAST((ABS(CHECKSUM(NEWID())) % 5000 + 10) AS DECIMAL(15,2)),  -- сумма 10Ц5 010

    CASE 
        WHEN n.n % 4 = 0 THEN 'Credit Card'
        WHEN n.n % 4 = 1 THEN 'Debit Card'
        WHEN n.n % 4 = 2 THEN 'Cash'
        ELSE 'Mobile Payment'
    END,

    DATEADD(MINUTE, -(ABS(CHECKSUM(NEWID())) % 10000), GETDATE())  -- случайна€ дата за последние ~7 дней

FROM Numbers n
CROSS APPLY (
    SELECT TOP 1 MerchantID
    FROM Merchants
    ORDER BY NEWID()
) m;

-----------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------

--1
select top 3
c.customerid, c.fullname,
sum(a.balance) as totalbalance
from customers c
join accounts a 
on c.customerid = a.customerid
group by c.customerid, c.fullname
order by totalbalance desc

--2
select c.customerid, c.fullname,
count(l.loanid) as activeloans
from customers c
join loans l on c.customerid = l.customerid
where l.status = 'active'
group by c.customerid, c.fullname
having count(l.loanid) > 1

--3
select  t.transactionid, t.accountid, t.amount,
t.date, f.risklevel
from transactions t
join frauddetection f on t.transactionid = f.transactionid
where f.risklevel in ('high', 'critical')

--4
select b.branchid, b.branchname,
sum(l.amount) as totalloanamount
from loans l
join customers c on l.customerid = c.customerid
join accounts a on c.customerid = a.customerid
join branches b on a.branchid = b.branchid
group by b.branchid, b.branchnam
