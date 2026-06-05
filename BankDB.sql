-- 1. Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS BankDB;
USE BankDB;

-- 2. Customers Table: Stores customer personal information
CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY, -- Unique ID for each customer
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    NationalID CHAR(10) NOT NULL UNIQUE,       -- National ID must be unique
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100),
    Address TEXT
);

-- 3. Branches Table: Stores bank branch details
CREATE TABLE Branches (
    BranchID INT AUTO_INCREMENT PRIMARY KEY,
    BranchName VARCHAR(100) NOT NULL,
    BranchCode VARCHAR(20) NOT NULL UNIQUE,    -- Unique code for each branch
    City VARCHAR(50),
    Address TEXT
);

-- 4. Employees Table: Stores bank staff information linked to branches
CREATE TABLE Employees (
    EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
    BranchID INT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Role VARCHAR(50),                          -- e.g., Manager, Teller
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

-- 5. Accounts Table: Links customers to branches and stores balance
CREATE TABLE Accounts (
    AccountID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    BranchID INT,
    -- Using ENUM for strict type checking
    AccountType ENUM('Checking', 'Savings', 'Loan') NOT NULL,
    Balance DECIMAL(15, 2) DEFAULT 0.00,       -- High precision for currency
    DateOpened DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

-- 6. Transactions Table: Records all account activities
CREATE TABLE Transactions (
    TransactionID INT AUTO_INCREMENT PRIMARY KEY,
    AccountID INT,
    -- Transaction types restricted to Deposit, Withdrawal, or Transfer
    TransactionType ENUM('Deposit', 'Withdrawal', 'Transfer') NOT NULL,
    Amount DECIMAL(15, 2) NOT NULL,
    TransactionDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Description VARCHAR(255),                  -- Optional description of the transaction
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);




-- 1. Insert dummy data into Branches
-- We start here because branches don't depend on other tables.
INSERT INTO Branches (BranchName, BranchCode, City, Address) VALUES
('Tabriz Central', 'TBZ-001', 'Tabriz', 'Imam Khomeini St, Near Blue Mosque'),
('El Goli Branch', 'TBZ-002', 'Tabriz', 'El Goli Blvd, Shahgoli Park Entrance'),
('Tehran Tech Hub', 'THR-101', 'Tehran', 'Vanak Sq, Tech Tower');

-- 2. Insert dummy data into Customers
-- Including a record for me (Meysam) and some random users.
INSERT INTO Customers (FirstName, LastName, NationalID, PhoneNumber, Email, Address) VALUES
('Meysam', 'Ahmadi', '1360000001', '09140001111', 'meysam.ahmadi@uni.ac.ir', 'Tabriz, Azarbaijan Shahid Madani Univ'),
('Sara', 'Rad', '0012345678', '09121112222', 'sara.rad@gmail.com', 'Tehran, Saadat Abad'),
('Ali', 'Tabrizi', '1379998887', '09149998888', 'ali.tabrizi@yahoo.com', 'Tabriz, Abresan Crossroad');

-- 3. Insert dummy data into Employees
-- Linking employees to the created branches.
INSERT INTO Employees (BranchID, FirstName, LastName, Role) VALUES
(1, 'Reza', 'Modiri', 'Branch Manager'), -- Works at Tabriz Central
(1, 'Zahra', 'Kamali', 'Teller'),         -- Works at Tabriz Central
(2, 'Babak', 'Javadi', 'Loan Officer'),   -- Works at El Goli Branch
(3, 'Nima', 'Afshar', 'System Admin');    -- Works at Tehran Tech Hub

-- 4. Insert dummy data into Accounts
-- Creating accounts for the customers.
-- Note: Assuming CustomerID 1 is Meysam.
INSERT INTO Accounts (CustomerID, BranchID, AccountType, Balance, DateOpened) VALUES
(1, 1, 'Savings', 50000000.00, '2025-01-10 09:30:00'),  -- Meysam's Savings
(1, 2, 'Checking', 2500000.00, '2025-02-01 11:00:00'),  -- Meysam's Checking
(2, 3, 'Checking', 12000000.00, '2024-11-20 10:15:00'), -- Sara's Account
(3, 1, 'Loan', -5000000.00, '2025-01-05 08:45:00');     -- Ali has a loan

-- 5. Insert dummy data into Transactions
-- Creating history for the accounts.
INSERT INTO Transactions (AccountID, TransactionType, Amount, Description, TransactionDate) VALUES
(1, 'Deposit', 10000000.00, 'Freelance Project Payment', '2026-02-01 10:00:00'),
(1, 'Withdrawal', 500000.00, 'Cafe Latte & Cake', '2026-02-02 16:30:00'),
(2, 'Transfer', 200000.00, 'Transfer to friend', '2026-02-03 12:00:00'),
(3, 'Deposit', 12000000.00, 'Monthly Salary', '2026-02-01 08:00:00'),
(1, 'Transfer', 1500000.00, 'Tuition Fee', '2026-02-05 09:15:00');


-- Query 1: Find customers with total balance > 50,000,000 across all accounts
SELECT
    c.FirstName,
    c.LastName,
    COUNT(a.AccountID) AS NumberOfAccounts, -- How many accounts they have
    SUM(a.Balance) AS TotalBalance          -- Their total wealth in the bank
FROM
    Customers c
JOIN
    Accounts a ON c.CustomerID = a.CustomerID
GROUP BY
    c.CustomerID, c.FirstName, c.LastName
HAVING
    SUM(a.Balance) > 50000000
ORDER BY
    TotalBalance DESC; -- Show richest first




-- Query 2: Report transaction volume per branch (Multi-table Join)
SELECT
    b.BranchName,
    b.City,
    COUNT(t.TransactionID) AS TransactionCount, -- Number of transactions
    COALESCE(SUM(t.Amount), 0) AS TotalVolume   -- Total money moved (handle NULLs with 0)
FROM
    Branches b
LEFT JOIN
    Accounts a ON b.BranchID = a.BranchID
LEFT JOIN
    Transactions t ON a.AccountID = t.AccountID
GROUP BY
    b.BranchID, b.BranchName, b.City
ORDER BY
    TransactionCount DESC; -- Busiest branch first