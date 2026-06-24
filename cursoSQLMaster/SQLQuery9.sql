-- =============================================================
-- LABORATORIO DE PRÁCTICAS PRIVADO
-- Entorno: SQL Server (SSMS)
-- Base de Datos: Sandbox_Practicas_SQL
-- =============================================================

USE master;
GO

-- 1. LIMPIEZA DEL ENTORNO (Solo afecta a nuestra base de datos de pruebas)
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'Sandbox_Practicas_SQL')
BEGIN
    ALTER DATABASE Sandbox_Practicas_SQL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Sandbox_Practicas_SQL;
END
GO

-- 2. CREACIÓN DE LA NUEVA BASE DE DATOS
CREATE DATABASE Sandbox_Practicas_SQL;
GO

USE Sandbox_Practicas_SQL;
GO

-- ======================================================
-- TABLA 1: Clientes (customers)
-- ======================================================
CREATE TABLE customers (
    customerid INT NOT NULL PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NULL,
    country VARCHAR(50) NOT NULL,
    score INT NULL
);

INSERT INTO customers (customerid, firstname, lastname, country, score) VALUES
(1, 'Jossef', 'Goldberg', 'Germany', 350),
(2, 'Kevin', 'Brown', 'USA', 900),
(3, 'Mary', NULL, 'USA', 750),
(4, 'Mark', 'Schwarz', 'Germany', 500),
(5, 'Anna', 'Adams', 'USA', NULL);

-- ======================================================
-- TABLA 2: Productos (products)
-- ======================================================
CREATE TABLE products (
    productid INT NOT NULL PRIMARY KEY,
    product VARCHAR(50) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price INT NOT NULL
);

INSERT INTO products (productid, product, category, price) VALUES
(101, 'Bottle', 'Accessories', 10),
(102, 'Tire', 'Accessories', 15),
(103, 'Socks', 'Clothing', 20),
(104, 'Caps', 'Clothing', 25),
(105, 'Gloves', 'Clothing', 30);

-- ======================================================
-- TABLA 3: Empleados / Vendedores (employees)
-- ======================================================
CREATE TABLE employees (
    employeeid INT NOT NULL PRIMARY KEY,
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NULL,
    department VARCHAR(50) NOT NULL,
    birthdate DATE NOT NULL,
    gender CHAR(1) NOT NULL,
    salary INT NOT NULL,
    managerid INT NULL,
    CONSTRAINT fk_employees_manager FOREIGN KEY (managerid) REFERENCES employees (employeeid) ON DELETE NO ACTION
);

INSERT INTO employees (employeeid, firstname, lastname, department, birthdate, gender, salary, managerid) VALUES
(1, 'Frank', 'Lee', 'Marketing', '1988-12-05', 'M', 55000, NULL),
(2, 'Kevin', 'Brown', 'Marketing', '1972-11-25', 'M', 65000, 1),
(3, 'Mary', NULL, 'Sales', '1986-01-05', 'F', 75000, 1),
(4, 'Michael', 'Ray', 'Sales', '1977-02-10', 'M', 90000, 2),
(5, 'Carol', 'Baker', 'Sales', '1982-02-11', 'F', 55000, 3);

-- ======================================================
-- TABLA 4: Órdenes de Venta (orders)
-- ======================================================
CREATE TABLE orders (
    orderid INT NOT NULL PRIMARY KEY,
    productid INT NULL,
    customerid INT NULL,
    salespersonid INT NULL,
    orderdate DATE NOT NULL,
    shipdate DATE NULL,
    orderstatus VARCHAR(50) NOT NULL,
    shipaddress VARCHAR(255) NULL,
    billaddress VARCHAR(255) NULL,
    quantity INT NOT NULL,
    sales INT NOT NULL,
    creationtime DATETIME DEFAULT GETDATE(),
    
    CONSTRAINT fk_orders_product FOREIGN KEY (productid) REFERENCES products (productid) ON DELETE SET NULL,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customerid) REFERENCES customers (customerid) ON DELETE SET NULL,
    CONSTRAINT fk_orders_employee FOREIGN KEY (salespersonid) REFERENCES employees (employeeid) ON DELETE SET NULL
);

INSERT INTO orders (orderid, productid, customerid, salespersonid, orderdate, shipdate, orderstatus, shipaddress, billaddress, quantity, sales) VALUES
(1, 101, 2, 3, '2026-01-01', '2026-01-05', 'Delivered', '9833 Mt. Dias Blv.', '1226 Shoe St.', 1, 10),
(2, 102, 3, 3, '2026-01-05', '2026-01-10', 'Shipped', '250 Race Court', NULL, 1, 15),
(3, 101, 1, 5, '2026-01-10', '2026-01-25', 'Delivered', '8157 W. Book', '8157 W. Book', 2, 20),
(4, 105, 1, 3, '2026-01-20', '2026-01-25', 'Shipped', '5724 Victory Lane', '', 2, 60),
(5, 104, 2, 5, '2026-02-01', '2026-02-05', 'Delivered', NULL, NULL, 1, 25),
(6, 104, 3, 5, '2026-02-05', '2026-02-10', 'Delivered', '1792 Belmont Rd.', NULL, 2, 50),
(7, 102, 1, 1, '2026-02-15', '2026-02-27', 'Delivered', '136 Balboa Court', '', 2, 30),
(8, 101, 4, 3, '2026-02-18', '2026-02-27', 'Shipped', '2947 Vine Lane', '4311 Clay Rd', 3, 90),
(9, 101, 2, 3, '2026-03-10', '2026-03-15', 'Shipped', '3768 Door Way', '', 2, 20),
(10, 102, 3, 5, '2026-03-15', '2026-03-20', 'Shipped', NULL, NULL, 0, 60);
GO

-- 3. VERIFICACIÓN
SELECT 'Sandbox_Practicas_SQL lista para usar' AS Estado;
GO