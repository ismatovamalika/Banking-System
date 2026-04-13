create database BankingSystem4DB;

use BankingSystem4DB;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
    DOB DATE,
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Address VARCHAR(200),
    NationalID VARCHAR(50),
    TaxID VARCHAR(50),
    EmploymentStatus VARCHAR(50),
    AnnualIncome DECIMAL(12,2),
    CreatedAt DATETIME,
    UpdatedAt DATETIME
);

CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(100),
    Address VARCHAR(200),
    City VARCHAR(50),
    State VARCHAR(50),
    Country VARCHAR(50),
    ManagerID INT,
    ContactNumber VARCHAR(20)
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100),
    ManagerID INT
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    BranchID INT,
    DepartmentID INT,
    FullName VARCHAR(100),
    Position VARCHAR(50),
    Salary DECIMAL(12,2),
    HireDate DATE,
    Status VARCHAR(20),

    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Salaries (
    SalaryID INT PRIMARY KEY,
    EmployeeID INT,
    BaseSalary DECIMAL(12,2),
    Bonus DECIMAL(12,2),
    Deductions DECIMAL(12,2),
    PaymentDate DATE,

    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE EmployeeAttendance (
    AttendanceID INT PRIMARY KEY,
    EmployeeID INT,
    CheckInTime DATETIME,
    CheckOutTime DATETIME,
    TotalHours DECIMAL(5,2),

    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    BranchID INT,
    AccountType VARCHAR(50),
    Balance DECIMAL(12,2),
    Currency VARCHAR(10),
    Status VARCHAR(20),
    CreatedDate DATE,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(50),
    Amount DECIMAL(12,2),
    Currency VARCHAR(10),
    Date DATETIME,
    Status VARCHAR(20),
    ReferenceNo VARCHAR(50),

    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

CREATE TABLE CreditCards (
    CardID INT PRIMARY KEY,
    CustomerID INT,
    CardNumber VARCHAR(20),
    CardType VARCHAR(50),
    CVV VARCHAR(5),
    ExpiryDate DATE,
    LimitAmount DECIMAL(12,2),
    Status VARCHAR(20),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE CreditCardTransactions (
    TransactionID INT PRIMARY KEY,
    CardID INT,
    Merchant VARCHAR(100),
    Amount DECIMAL(12,2),
    Currency VARCHAR(10),
    Date DATETIME,
    Status VARCHAR(20),

    FOREIGN KEY (CardID) REFERENCES CreditCards(CardID)
);

CREATE TABLE OnlineBankingUsers (
    UserID INT PRIMARY KEY,
    CustomerID INT,
    Username VARCHAR(100),
    PasswordHash VARCHAR(200),
    LastLogin DATETIME,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE MobileBankingTransactions (
    TransactionID INT PRIMARY KEY,
    CustomerID INT,
    DeviceID VARCHAR(100),
    AppVersion VARCHAR(20),
    TransactionType VARCHAR(50),
    Amount DECIMAL(12,2),
    Date DATETIME,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE BillPayments (
    PaymentID INT PRIMARY KEY,
    CustomerID INT,
    BillerName VARCHAR(100),
    Amount DECIMAL(12,2),
    Date DATETIME,
    Status VARCHAR(20),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanType VARCHAR(50),
    Amount DECIMAL(12,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    Status VARCHAR(20),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE LoanPayments (
    PaymentID INT PRIMARY KEY,
    LoanID INT,
    AmountPaid DECIMAL(12,2),
    PaymentDate DATE,
    RemainingBalance DECIMAL(12,2),

    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

CREATE TABLE CreditScores (
    CustomerID INT PRIMARY KEY,
    CreditScore INT,
    UpdatedAt DATETIME,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE DebtCollection (
    DebtID INT PRIMARY KEY,
    CustomerID INT,
    AmountDue DECIMAL(12,2),
    DueDate DATE,
    CollectorAssigned VARCHAR(100),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE KYC (
    KYCID INT PRIMARY KEY,
    CustomerID INT,
    DocumentType VARCHAR(50),
    DocumentNumber VARCHAR(100),
    VerifiedBy VARCHAR(100),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE FraudDetection (
    FraudID INT PRIMARY KEY,
    CustomerID INT,
    TransactionID INT,
    RiskLevel VARCHAR(50),
    ReportedDate DATETIME,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (TransactionID) REFERENCES Transactions(TransactionID)
);

CREATE TABLE AMLCases (
    CaseID INT PRIMARY KEY,
    CustomerID INT,
    CaseType VARCHAR(50),
    Status VARCHAR(50),
    InvestigatorID INT,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE RegulatoryReports (
    ReportID INT PRIMARY KEY,
    ReportType VARCHAR(100),
    SubmissionDate DATE
);

CREATE TABLE Investments (
    InvestmentID INT PRIMARY KEY,
    CustomerID INT,
    InvestmentType VARCHAR(50),
    Amount DECIMAL(12,2),
    ROI DECIMAL(5,2),
    MaturityDate DATE,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE StockTradingAccounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    BrokerageFirm VARCHAR(100),
    TotalInvested DECIMAL(12,2),
    CurrentValue DECIMAL(12,2),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE ForeignExchange (
    FXID INT PRIMARY KEY,
    CustomerID INT,
    CurrencyPair VARCHAR(20),
    ExchangeRate DECIMAL(10,4),
    AmountExchanged DECIMAL(12,2),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE InsurancePolicies (
    PolicyID INT PRIMARY KEY,
    CustomerID INT,
    InsuranceType VARCHAR(50),
    PremiumAmount DECIMAL(12,2),
    CoverageAmount DECIMAL(12,2),

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Claims (
    ClaimID INT PRIMARY KEY,
    PolicyID INT,
    ClaimAmount DECIMAL(12,2),
    Status VARCHAR(50),
    FiledDate DATE,

    FOREIGN KEY (PolicyID) REFERENCES InsurancePolicies(PolicyID)
);

CREATE TABLE UserAccessLogs (
    LogID INT PRIMARY KEY,
    UserID INT,
    ActionType VARCHAR(100),
    Timestamp DATETIME
);

CREATE TABLE CyberSecurityIncidents (
    IncidentID INT PRIMARY KEY,
    AffectedSystem VARCHAR(100),
    ReportedDate DATE,
    ResolutionStatus VARCHAR(50)
);

CREATE TABLE Merchants (
    MerchantID INT PRIMARY KEY,
    MerchantName VARCHAR(100),
    Industry VARCHAR(100),
    Location VARCHAR(100),
    CustomerID INT,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE MerchantTransactions (
    TransactionID INT PRIMARY KEY,
    MerchantID INT,
    Amount DECIMAL(12,2),
    PaymentMethod VARCHAR(50),
    Date DATETIME,

    FOREIGN KEY (MerchantID) REFERENCES Merchants(MerchantID)
);

INSERT INTO Customers
SELECT TOP 5000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
'Customer ' + CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
DATEADD(YEAR,-25,GETDATE()),
'customer'+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR)+'@mail.com',
'+998901234567',
'Tashkent',
'ID'+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'TAX'+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'Employed',
ABS(CHECKSUM(NEWID())) % 50000 + 1000,
GETDATE(),
GETDATE()
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO Branches
SELECT TOP 20
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
'Branch '+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'Street',
'Tashkent',
'Tashkent',
'Uzbekistan',
NULL,
'+998901234567'
FROM sys.objects

INSERT INTO Departments
SELECT TOP 10
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
'Department '+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
NULL
FROM sys.objects

INSERT INTO Employees
SELECT TOP 200
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 20 + 1,
ABS(CHECKSUM(NEWID())) % 10 + 1,
'Employee '+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'Staff',
ABS(CHECKSUM(NEWID())) % 4000 + 2000,
GETDATE(),
'Active'
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO Salaries (SalaryID, EmployeeID, BaseSalary, Bonus, Deductions, PaymentDate)
SELECT
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
EmployeeID,
ABS(CHECKSUM(NEWID())) % 3000 + 2000,
500,
100,
GETDATE()
FROM Employees

INSERT INTO EmployeeAttendance (AttendanceID, EmployeeID, CheckInTime, CheckOutTime, TotalHours)
SELECT TOP 5000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 200 + 1,
GETDATE(),
DATEADD(HOUR,8,GETDATE()),
8
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO Accounts (AccountID, CustomerID, BranchID, AccountType, Balance, Currency, Status, CreatedDate)
SELECT TOP 15000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
ABS(CHECKSUM(NEWID())) % 20 + 1,
CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Savings' ELSE 'Checking' END,
ABS(CHECKSUM(NEWID())) % 20000,
'USD',
'Active',
GETDATE()
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO Transactions (TransactionID, AccountID, TransactionType, Amount, Currency, Date, Status, ReferenceNo)
SELECT TOP 80000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 15000 + 1,
CASE 
WHEN ABS(CHECKSUM(NEWID())) % 3 = 0 THEN 'Deposit'
WHEN ABS(CHECKSUM(NEWID())) % 3 = 1 THEN 'Withdrawal'
ELSE 'Transfer'
END,
ABS(CHECKSUM(NEWID())) % 1000,
'USD',
GETDATE(),
'Completed',
'REF'+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR)
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO CreditCards (CardID, CustomerID, CardNumber, CardType, CVV, ExpiryDate, LimitAmount, Status)
SELECT TOP 3000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'4000'+CAST(100000000 + ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'Visa',
'123',
DATEADD(YEAR,3,GETDATE()),
ABS(CHECKSUM(NEWID())) % 10000 + 1000,
'Active'
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO CreditCardTransactions (TransactionID, CardID, Merchant, Amount, Currency, Date, Status)
SELECT TOP 20000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 3000 + 1,
'Amazon',
ABS(CHECKSUM(NEWID())) % 500,
'USD',
GETDATE(),
'Completed'
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO Loans (LoanID, CustomerID, LoanType, Amount, InterestRate, StartDate, EndDate, Status)
SELECT TOP 2000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Personal',
ABS(CHECKSUM(NEWID())) % 20000,
12,
GETDATE(),
DATEADD(YEAR,3,GETDATE()),
'Active'
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO LoanPayments (PaymentID, LoanID, AmountPaid, PaymentDate, RemainingBalance)
SELECT TOP 8000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 2000 + 1,
500,
GETDATE(),
2000
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO CreditScores (CustomerID, CreditScore, UpdatedAt)
SELECT
CustomerID,
ABS(CHECKSUM(NEWID())) % 850,
GETDATE()
FROM Customers

INSERT INTO DebtCollection (DebtID, CustomerID, AmountDue, DueDate, CollectorAssigned)
SELECT TOP 1000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
ABS(CHECKSUM(NEWID())) % 10000,
GETDATE(),
'Collector A'
FROM sys.objects

INSERT INTO KYC (KYCID, CustomerID, DocumentType, DocumentNumber, VerifiedBy)
SELECT TOP 3000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Passport',
'DOC'+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'Admin'
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO FraudDetection (FraudID, CustomerID, TransactionID, RiskLevel, ReportedDate)
SELECT TOP 500
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
    a.CustomerID,
    t.TransactionID,
    CASE 
        WHEN ABS(CHECKSUM(NEWID())) % 3 = 0 THEN 'High'
        WHEN ABS(CHECKSUM(NEWID())) % 3 = 1 THEN 'Medium'
        ELSE 'Low'
    END,
    GETDATE()
FROM Transactions t
JOIN Accounts a ON t.AccountID = a.AccountID
ORDER BY NEWID()

INSERT INTO AMLCases (CaseID, CustomerID, CaseType, Status, InvestigatorID)
SELECT TOP 500
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Fraud',
'Open',
ABS(CHECKSUM(NEWID())) % 200 + 1
FROM sys.objects

INSERT INTO RegulatoryReports (ReportID, ReportType, SubmissionDate)
SELECT TOP 100
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
'Monthly',
GETDATE()
FROM sys.objects

INSERT INTO Investments (InvestmentID, CustomerID, InvestmentType, Amount, ROI, MaturityDate)
SELECT TOP 1000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Stocks',
ABS(CHECKSUM(NEWID())) % 10000,
5,
DATEADD(YEAR,2,GETDATE())
FROM sys.objects

INSERT INTO StockTradingAccounts (AccountID, CustomerID, BrokerageFirm, TotalInvested, CurrentValue)
SELECT TOP 1000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'BrokerX',
5000,
7000
FROM sys.objects

INSERT INTO ForeignExchange (FXID, CustomerID, CurrencyPair, ExchangeRate, AmountExchanged)
SELECT TOP 1000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'USD/UZS',
12000,
1000
FROM sys.objects

INSERT INTO InsurancePolicies (PolicyID, CustomerID, InsuranceType, PremiumAmount, CoverageAmount)
SELECT TOP 1500
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Health',
500,
10000
FROM sys.objects

INSERT INTO Claims (ClaimID, PolicyID, ClaimAmount, FiledDate, Status)
SELECT TOP 500
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS ClaimID,
    p.PolicyID,
    ABS(CHECKSUM(NEWID())) % 10000 + 1000 AS ClaimAmount,
    GETDATE() AS FiledDate,
    'Approved' AS Status
FROM InsurancePolicies p
ORDER BY NEWID();

INSERT INTO UserAccessLogs (LogID, UserID, ActionType, Timestamp)
SELECT TOP 2000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 3000 + 1,
'Login',
GETDATE()
FROM sys.objects

INSERT INTO CyberSecurityIncidents (IncidentID, AffectedSystem, ReportedDate, ResolutionStatus)
SELECT TOP 100
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
'CoreBanking',
GETDATE(),
'Resolved'
FROM sys.objects

INSERT INTO Merchants (MerchantID, MerchantName, Industry, Location, CustomerID)
SELECT TOP 300
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
'Merchant '+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'Retail',
'Tashkent',
ABS(CHECKSUM(NEWID())) % 5000 + 1
FROM sys.objects

INSERT INTO MerchantTransactions (TransactionID, MerchantID, Amount, PaymentMethod, Date)
SELECT TOP 5000
    ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS TransactionID,
    m.MerchantID,
    ABS(CHECKSUM(NEWID())) % 1000 AS Amount,
    'Card' AS PaymentMethod,
    GETDATE() AS Date
FROM Merchants m
CROSS JOIN sys.objects b  -- just to generate multiple rows

INSERT INTO OnlineBankingUsers (UserID, CustomerID, Username, PasswordHash, LastLogin)
SELECT TOP 3000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'user'+CAST(ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS VARCHAR),
'hash',
GETDATE()
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO MobileBankingTransactions (TransactionID, CustomerID, DeviceID, AppVersion, TransactionType, Amount, Date)
SELECT TOP 10000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Device1',
'1.0',
'Transfer',
ABS(CHECKSUM(NEWID())) % 500,
GETDATE()
FROM sys.objects a CROSS JOIN sys.objects b

INSERT INTO BillPayments (PaymentID, CustomerID, BillerName, Amount, Date, Status)
SELECT TOP 5000
ROW_NUMBER() OVER (ORDER BY (SELECT NULL)),
ABS(CHECKSUM(NEWID())) % 5000 + 1,
'Electricity',
ABS(CHECKSUM(NEWID())) % 300,
GETDATE(),
'Paid'
FROM sys.objects a CROSS JOIN sys.objects b

--Topshiriqlar

--1.Top 3 Customers by Total Balance

select top 3 c.CustomerID, c.FullName, sum(a.Balance) as TotalBalance
from Customers c
join Accounts a on c.CustomerID = a.CustomerID
group by c.CustomerID, c.FullName
order by TotalBalance desc;

--2.Customers with >1 Active Loan

select c.fullname,count(l.LoanID) as activeLoans
from Customers c join Loans l on 
c.CustomerID=l.CustomerID 
where l.Status='active' group by c.FullName
having count(l.LoanID)>1;

--3.Fraudulent Transactions

select t.transactionID, f.risklevel from Transactions t
join FraudDetection f on t.TransactionID=f.TransactionID
where f.RiskLevel='high';

--4.Total Loan Amount Issued Per Branch

select b.BranchName, sum(l.Amount) as AllLoanAmount
from Loans l join Accounts a on l.CustomerID = a.CustomerID
join Branches b on a.BranchID = b.BranchID
group by b.BranchName
order by AllLoanAmount desc;

--5.Multiple Large Transactions (>$10,000 in 1 hour)

select distinct c.CustomerID, c.FullName
from Transactions t1 join Transactions t2 
on t1.AccountID = t2.AccountID
and t1.TransactionID <> t2.TransactionID
and ABS(DATEDIFF(MINUTE, t1.Date, t2.Date)) <= 60
join Accounts a on t1.AccountID = a.AccountID
join Customers c on a.CustomerID = c.CustomerID
where t1.Amount > 10000 and t2.Amount > 10000;

--6. Transactions from Different Countries within 10 minutes
ALTER TABLE Transactions
ADD Country VARCHAR(50);

UPDATE Transactions
SET Country = 
CASE 
    WHEN ABS(CHECKSUM(NEWID())) % 3 = 0 THEN 'Uzbekistan'
    WHEN ABS(CHECKSUM(NEWID())) % 3 = 1 THEN 'USA'
    ELSE 'Germany'
END;

select distinct c.CustomerID, c.FullName
from Transactions t1 join Transactions t2 
on t1.AccountID = t2.AccountID
and t1.TransactionID <> t2.TransactionID
and ABS(DATEDIFF(MINUTE, t1.date, t2.Date)) <= 10
and t1.country <> t2.Country
join Accounts a on t1.AccountID = a.AccountID
join Customers c on a.CustomerID = c.CustomerID;



