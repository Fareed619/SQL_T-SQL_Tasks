
CREATE DATABASE SalesManagementDB;
GO

USE SalesManagementDB;
GO

-- 1. Customers
CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(50),
    RegistrationDate DATE NOT NULL
);

-- 2. Employees
CREATE TABLE Employees
(
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    Salary DECIMAL(10,2),
    HireDate DATE
);

-- 3. Products
CREATE TABLE Products
(
    ProductID INT PRIMARY KEY IDENTITY(1,1),
    ProductName VARCHAR(100) NOT NULL,
    Category VARCHAR(50),
    UnitPrice DECIMAL(10,2) NOT NULL,
    StockQuantity INT NOT NULL
);

-- 4. Orders
CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    EmployeeID INT NOT NULL,
    OrderDate DATETIME NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) NOT NULL,

    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID)
        REFERENCES Customers(CustomerID),

    CONSTRAINT FK_Orders_Employees
        FOREIGN KEY (EmployeeID)
        REFERENCES Employees(EmployeeID)
);
GO

-- Customers
INSERT INTO Customers
(FullName, Email, City, RegistrationDate)
VALUES
('John Smith', 'john@email.com', 'Beirut', '2025-01-10'),
('Sarah Johnson', 'sarah@email.com', 'Tripoli', '2025-02-15'),
('Michael Brown', 'michael@email.com', 'Beirut', '2025-03-20'),
('Emma Wilson', 'emma@email.com', 'Sidon', '2025-04-05'),
('David Miller', 'david@email.com', 'Byblos', '2025-05-12'),
('Olivia Davis', 'olivia@email.com', 'Tripoli', '2025-06-18'),
('James Taylor', 'james@email.com', 'Beirut', '2025-07-22'),
('Sophia Anderson', 'sophia@email.com', 'Zahle', '2025-08-30'),
('Daniel Thomas', 'daniel@email.com', 'Sidon', '2025-09-14'),
('Isabella Moore', 'isabella@email.com', 'Beirut', '2025-10-25');

-- Employees
INSERT INTO Employees
(FullName, Department, Salary, HireDate)
VALUES
('Robert Wilson', 'Sales', 2500, '2022-01-15'),
('Emily Clark', 'Sales', 2800, '2021-05-20'),
('William Harris', 'IT', 3200, '2020-03-10'),
('Ava Martin', 'Sales', 2300, '2023-07-01'),
('Ethan Lewis', 'Marketing', 2600, '2022-11-12');

-- Products
INSERT INTO Products
(ProductName, Category, UnitPrice, StockQuantity)
VALUES
('Laptop', 'Electronics', 1200, 15),
('Smartphone', 'Electronics', 800, 30),
('Headphones', 'Accessories', 100, 50),
('Keyboard', 'Accessories', 50, 8),
('Office Chair', 'Furniture', 250, 12),
('Desk', 'Furniture', 400, 5),
('Monitor', 'Electronics', 300, 20),
('Mouse', 'Accessories', 25, 100),
('Printer', 'Electronics', 450, 7),
('Bookshelf', 'Furniture', 180, 0);

-- Orders
INSERT INTO Orders
(CustomerID, EmployeeID, OrderDate, TotalAmount, Status)
VALUES
(1, 1, '2025-01-05 10:30:00', 1300, 'Completed'),
(2, 2, '2025-01-12 14:15:00', 800, 'Completed'),
(3, 1, '2025-02-03 09:45:00', 950, 'Pending'),
(4, 4, '2025-02-15 16:20:00', 450, 'Completed'),
(5, 2, '2025-03-01 11:10:00', 1700, 'Cancelled'),
(1, 1, '2025-03-12 13:00:00', 250, 'Completed'),
(6, 4, '2025-04-05 10:00:00', 600, 'Completed'),
(7, 2, '2025-04-20 15:30:00', 1200, 'Pending'),
(8, 1, '2025-05-10 12:45:00', 400, 'Completed'),
(9, 4, '2025-05-22 09:20:00', 900, 'Completed'),
(10, 2, '2025-06-15 14:00:00', 2200, 'Completed'),
(3, 1, '2025-07-01 10:30:00', 1500, 'Cancelled'),
(5, 4, '2025-07-18 16:00:00', 750, 'Completed'),
(6, 2, '2025-08-09 11:15:00', 1100, 'Completed'),
(7, 1, '2025-08-25 13:40:00', 300, 'Pending'),
(8, 4, '2025-09-10 10:50:00', 1800, 'Completed'),
(9, 2, '2025-10-05 15:20:00', 650, 'Completed'),
(10, 1, '2025-10-21 12:10:00', 1400, 'Completed'),
(1, 4, '2025-11-11 09:30:00', 500, 'Pending'),
(2, 2, '2025-12-01 14:45:00', 2000, 'Completed');
GO
