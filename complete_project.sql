-- COMPLETE PROJECT

CREATE DATABASE retail_analysis;
USE retail_analysis;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50),
    signup_date DATE
);

CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

CREATE TABLE Order_Items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

INSERT INTO Customers (first_name, last_name, city, signup_date) VALUES
('John','Doe','New York','2024-01-10'),
('Jane','Smith','Los Angeles','2024-02-15'),
('Mike','Brown','Chicago','2024-03-20'),
('Ana','Lopez','Miami','2024-04-05');

INSERT INTO Products (product_name, category, price) VALUES
('Laptop','Electronics',1200.00),
('Phone','Electronics',800.00),
('Desk Chair','Furniture',150.00),
('Monitor','Electronics',300.00),
('Table','Furniture',400.00);

INSERT INTO Orders (customer_id, order_date) VALUES
(1,'2025-01-10'),
(2,'2025-01-15'),
(3,'2025-02-01'),
(1,'2025-02-10'),
(4,'2025-03-01');

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1,1,1),
(1,2,2),
(2,3,1),
(3,2,1),
(4,4,2),
(5,5,1);
