-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 3
-- Question Number: 3.2
-- Practical Title: Retail Analytics Using Joins, Subqueries and Aggregates

DROP SCHEMA IF EXISTS q32 CASCADE;
CREATE SCHEMA q32;
SET search_path TO q32;

CREATE TABLE customer (customer_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL, city VARCHAR(40));
CREATE TABLE product (product_id INT PRIMARY KEY, name VARCHAR(50) NOT NULL, category VARCHAR(30), price NUMERIC(10,2));
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT REFERENCES customer, order_date DATE);
CREATE TABLE order_item (order_id INT REFERENCES orders, product_id INT REFERENCES product,
  quantity INT CHECK (quantity>0), unit_price NUMERIC(10,2), PRIMARY KEY (order_id, product_id));

INSERT INTO customer VALUES (1,'Anil','Raipur'),(2,'Bina','Bhopal'),(3,'Chetan','Nagpur'),(4,'Deepa','Raipur');
INSERT INTO product VALUES (1,'Laptop','Electronics',45000),(2,'Mouse','Electronics',500),
 (3,'Chair','Furniture',3000),(4,'Desk','Furniture',7000),(5,'Notebook','Stationery',60);
INSERT INTO orders VALUES (1,1,'2026-10-05'),(2,2,'2026-10-20'),(3,1,'2026-11-02'),(4,3,'2026-12-01');
INSERT INTO order_item VALUES (1,1,1,45000),(1,2,2,500),(2,3,2,3000),(3,4,1,7000),(4,2,3,500);

CREATE VIEW order_total AS
SELECT order_id, customer_id, order_date, SUM(quantity*unit_price) AS total
FROM orders JOIN order_item USING (order_id) GROUP BY order_id, customer_id, order_date;

-- 1. Customer-wise totals
SELECT c.name, COALESCE(SUM(t.total),0) AS total_spent
FROM customer c LEFT JOIN order_total t USING (customer_id) GROUP BY c.customer_id, c.name ORDER BY 2 DESC;
-- 2. Products never ordered (correlated subquery)
SELECT name FROM product p WHERE NOT EXISTS (SELECT 1 FROM order_item i WHERE i.product_id=p.product_id);
-- 3. Highest-value order (subquery)
SELECT * FROM order_total WHERE total=(SELECT MAX(total) FROM order_total);
-- 4. Monthly revenue
SELECT to_char(order_date,'YYYY-MM') AS month, SUM(total) AS revenue FROM order_total GROUP BY 1 ORDER BY 1;
-- 5. Category-wise sales, above 1000
SELECT p.category, SUM(i.quantity*i.unit_price) AS sales
FROM order_item i INNER JOIN product p USING (product_id)
GROUP BY p.category HAVING SUM(i.quantity*i.unit_price)>1000 ORDER BY 2 DESC;
-- 6. Customers spending above the average of ordering customers
SELECT c.name, SUM(t.total) AS spent FROM customer c JOIN order_total t USING (customer_id)
GROUP BY c.customer_id, c.name
HAVING SUM(t.total) > (SELECT AVG(s) FROM (SELECT SUM(total) AS s FROM order_total GROUP BY customer_id) x);
