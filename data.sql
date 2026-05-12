INSERT INTO Customers (first_name, last_name, city, signup_date) VALUES
('John', 'Doe', 'New York', '2024-01-10'),
('Jane', 'Smith', 'Los Angeles', '2024-02-15'),
('Mike', 'Brown', 'Chicago', '2024-03-20'),
('Ana', 'Lopez', 'Miami', '2024-04-05');

INSERT INTO Products (product_name, category, price) VALUES
('Laptop', 'Electronics', 1200.00),
('Phone', 'Electronics', 800.00),
('Desk Chair', 'Furniture', 150.00),
('Monitor', 'Electronics', 300.00),
('Table', 'Furniture', 400.00);

INSERT INTO Orders (customer_id, order_date) VALUES
(1, '2025-01-10'),
(2, '2025-01-15'),
(3, '2025-02-01'),
(1, '2025-02-10'),
(4, '2025-03-01');

INSERT INTO Order_Items (order_id, product_id, quantity) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 2, 1),
(4, 4, 2),
(5, 5, 1);
