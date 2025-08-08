
DROP DATABASE IF EXISTS task4_sales_db;
CREATE DATABASE task4_sales_db;
USE task4_sales_db;

CREATE TABLE sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    sale_date DATE
);

INSERT INTO sales (product_name, category, quantity, unit_price, sale_date) VALUES
('Laptop', 'Electronics', 5, 55000, '2025-07-01'),
('Mouse', 'Electronics', 15, 800, '2025-07-02'),
('Keyboard', 'Electronics', 10, 1500, '2025-07-02'),
('Chair', 'Furniture', 7, 3500, '2025-07-03'),
('Table', 'Furniture', 4, 5000, '2025-07-04'),
('Sofa', 'Furniture', 2, 25000, '2025-07-05'),
('Shirt', 'Clothing', 20, 1200, '2025-07-06'),
('Jeans', 'Clothing', 12, 2000, '2025-07-07'),
('Jacket', 'Clothing', 5, 3500, '2025-07-08'),
('Mobile', 'Electronics', 8, 30000, '2025-07-09'),
('TV', 'Electronics', 3, 45000, '2025-07-10');

SELECT 
    category,
    SUM(quantity * unit_price) AS total_sales
FROM sales
GROUP BY category;

SELECT 
    category,
    ROUND(AVG(quantity * unit_price), 2) AS average_sales
FROM sales
GROUP BY category;

SELECT 
    category,
    SUM(quantity) AS total_quantity
FROM sales
GROUP BY category;

SELECT 
    category,
    SUM(quantity * unit_price) AS total_sales
FROM sales
GROUP BY category
HAVING total_sales > 100000;

SELECT 
    category,
    MAX(quantity * unit_price) AS highest_sale
FROM sales
GROUP BY category;

SELECT 
    category,
    COUNT(DISTINCT product_name) AS unique_products
FROM sales
GROUP BY category;

SELECT 
    category,
    COUNT(DISTINCT product_name) AS product_count,
    SUM(quantity * unit_price) AS total_sales,
    ROUND(AVG(quantity * unit_price), 2) AS avg_sales
FROM sales
GROUP BY category
ORDER BY total_sales DESC;
