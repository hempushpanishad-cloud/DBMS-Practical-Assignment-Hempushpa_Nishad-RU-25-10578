-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 4
-- Question Number: 4.2
-- Practical Title: Normalization Case Study: 1NF to BCNF

DROP SCHEMA IF EXISTS q42 CASCADE;
CREATE SCHEMA q42;
SET search_path TO q42;

-- 1NF: atomic values, one product per row
CREATE TABLE order_flat (order_id INT, order_date DATE, customer_id INT, customer_name TEXT,
  customer_city TEXT, product_id INT, product_name TEXT, unit_price NUMERIC(10,2), quantity INT,
  PRIMARY KEY (order_id, product_id));
INSERT INTO order_flat VALUES
 (1,'2026-12-01',10,'Anil','Raipur',100,'Pen',10,5),
 (1,'2026-12-01',10,'Anil','Raipur',101,'Book',80,1),
 (2,'2026-12-03',11,'Bina','Bhopal',100,'Pen',10,2);

-- 2NF removes partial dependencies; 3NF removes order -> customer -> name, city
CREATE TABLE customer (customer_id INT PRIMARY KEY, customer_name TEXT, customer_city TEXT);
CREATE TABLE product (product_id INT PRIMARY KEY, product_name TEXT, unit_price NUMERIC(10,2));
CREATE TABLE orders (order_id INT PRIMARY KEY, order_date DATE, customer_id INT REFERENCES customer);
CREATE TABLE order_item (order_id INT REFERENCES orders, product_id INT REFERENCES product,
  quantity INT, PRIMARY KEY (order_id, product_id));

INSERT INTO customer SELECT DISTINCT customer_id, customer_name, customer_city FROM order_flat;
INSERT INTO product SELECT DISTINCT product_id, product_name, unit_price FROM order_flat;
INSERT INTO orders SELECT DISTINCT order_id, order_date, customer_id FROM order_flat;
INSERT INTO order_item SELECT order_id, product_id, quantity FROM order_flat;

-- Lossless join check: both counts must be 0
CREATE VIEW rejoined AS
SELECT order_id, order_date, customer_id, customer_name, customer_city, product_id, product_name, unit_price, quantity
FROM order_item JOIN orders USING (order_id) JOIN customer USING (customer_id) JOIN product USING (product_id);
SELECT count(*) AS missing_rows FROM (SELECT * FROM order_flat EXCEPT SELECT * FROM rejoined) a;
SELECT count(*) AS extra_rows FROM (SELECT * FROM rejoined EXCEPT SELECT * FROM order_flat) b;
