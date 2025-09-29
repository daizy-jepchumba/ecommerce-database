# E-commerce Database Management System

##  Project Overview
This project is a **Relational Database Management System (RDBMS)** built using **MySQL**.  
It models a real-world **E-commerce Store**, including customers, products, categories, orders, payments, and shipping.

The database captures essential relationships such as:
- One-to-Many (e.g., a customer can place multiple orders)
- Many-to-Many (e.g., products can belong to multiple orders)
- One-to-One (e.g., each order has one payment)

---

##  Features
- Organized relational schema with proper constraints
- Implementation of **PRIMARY KEY**, **FOREIGN KEY**, **NOT NULL**, **UNIQUE**
- Handles real-world use cases:
  - Managing products and categories
  - Tracking customer orders
  - Payment and shipping details
  - Inventory control

---

##  Database Schema
### Tables Included:
1. **Customers**
2. **Categories**
3. **Products**
4. **Orders**
5. **OrderDetails**
6. **Payments**
7. **Shipping**

---

##  Installation & Setup
1. Install **MySQL Server** and **MySQL Workbench**.
2. Clone this repository:
   ```bash
   git clone https://github.com/daizy-jepchumba/ecommerce-db.git
   cd ecommerce-db
