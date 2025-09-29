-- ======================================
-- 1. Create Database
-- ======================================
DROP DATABASE IF EXISTS ecommerce_db;
CREATE DATABASE ecommerce_db;
USE ecommerce_db;

-- ======================================
-- 2. Create Tables
-- ======================================

-- Customers Table
CREATE TABLE Customers (
    customerID INT AUTO_INCREMENT PRIMARY KEY,
    firstName VARCHAR(50) NOT NULL,
    lastName VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20)
);

-- Categories Table
CREATE TABLE Categories (
    categoryID INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Products Table
CREATE TABLE Products (
    productID INT AUTO_INCREMENT PRIMARY KEY,
    productName VARCHAR(100) NOT NULL,
    productDescription TEXT,
    price DECIMAL(10,2) NOT NULL,
    stockQuantity INT NOT NULL,
    categoryID INT,
    FOREIGN KEY (categoryID) REFERENCES Categories(categoryID)
);

-- Orders Table
CREATE TABLE Orders (
    orderID INT AUTO_INCREMENT PRIMARY KEY,
    customerID INT NOT NULL,
    orderDate DATE NOT NULL,
    status ENUM('Pending', 'Shipped', 'Delivered', 'Cancelled') DEFAULT 'Pending',
    FOREIGN KEY (customerID) REFERENCES Customers(customerID)
);

-- OrderItems Table (many-to-many between Orders and Products)
CREATE TABLE OrderItems (
    orderItemID INT AUTO_INCREMENT PRIMARY KEY,
    orderID INT NOT NULL,
    productID INT NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (orderID) REFERENCES Orders(orderID),
    FOREIGN KEY (productID) REFERENCES Products(productID)
);

-- Payments Table
CREATE TABLE Payments (
    paymentID INT AUTO_INCREMENT PRIMARY KEY,
    orderID INT NOT NULL,
    paymentDate DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paymentMethod ENUM('Credit Card', 'Mpesa', 'PayPal', 'Bank Transfer') NOT NULL,
    FOREIGN KEY (orderID) REFERENCES Orders(orderID)
);

-- ======================================
-- 3. Insert Sample Data
-- ======================================

-- Insert Categories
INSERT INTO Categories (name) VALUES
('Electronics'),
('Accessories'),
('Home Appliances');

-- Insert Customers
INSERT INTO Customers (firstName, lastName, email, phone) VALUES
('Alice', 'Johnson', 'alice@example.com', '0712345678'),
('Bob', 'Smith', 'bob@example.com', '0723456789'),
('Clara', 'Williams', 'clara@example.com', '0734567890');

-- Insert Products
INSERT INTO Products (productName, productDescription, price, stockQuantity, categoryID) VALUES
('Smartphone', 'Latest model with 128GB storage', 500.00, 20, 1),
('Headphones', 'Noise Cancelling', 120.00, 50, 2),
('Microwave', '800W with timer', 250.00, 15, 3),
('Laptop', '14-inch display with 16GB RAM', 900.00, 10, 1),
('Wireless Mouse', 'Bluetooth mouse with long battery', 40.00, 100, 2);

-- Insert Orders
INSERT INTO Orders (customerID, orderDate, status) VALUES
(1, '2025-09-27', 'Pending'),
(2, '2025-09-26', 'Shipped'),
(3, '2025-09-25', 'Delivered');

-- Insert Order Items
INSERT INTO OrderItems (orderID, productID, quantity, subtotal) VALUES
(1, 1, 1, 500.00),
(1, 2, 2, 240.00),
(2, 3, 1, 250.00),
(3, 4, 1, 900.00),
(3, 5, 2, 80.00);

-- Insert Payments
INSERT INTO Payments (orderID, paymentDate, amount, paymentMethod) VALUES
(1, '2025-09-27', 740.00, 'Credit Card'),
(2, '2025-09-26', 250.00, 'Mpesa'),
(3, '2025-09-25', 980.00, 'PayPal');

-- ======================================
-- END OF SCRIPT
-- ======================================
