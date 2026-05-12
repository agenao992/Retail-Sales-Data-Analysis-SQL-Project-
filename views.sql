CREATE VIEW Sales_Dashboard AS
SELECT o.order_id, o.order_date,
       c.first_name, c.last_name,
       p.product_name, p.category,
       oi.quantity,
       (p.price * oi.quantity) AS revenue
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Order_Items oi ON o.order_id = oi.order_id
JOIN Products p ON oi.product_id = p.product_id;
