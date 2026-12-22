-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 5
-- Question Number: 5.3
-- Practical Title: Database Backup, Recovery and Relational-to-NoSQL Mapping

-- Run inside an empty database named shop_db (see backup_restore.sh)
CREATE TABLE customer (customer_id INT PRIMARY KEY, name TEXT NOT NULL, city TEXT);
CREATE TABLE product (product_id INT PRIMARY KEY, name TEXT NOT NULL, price NUMERIC(10,2));
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT REFERENCES customer, order_date DATE);
CREATE TABLE order_item (order_id INT REFERENCES orders, product_id INT REFERENCES product,
  quantity INT, unit_price NUMERIC(10,2), PRIMARY KEY (order_id, product_id));
INSERT INTO customer VALUES (1,'Anil','Raipur'),(2,'Bina','Bhopal');
INSERT INTO product VALUES (1,'Pen',10),(2,'Book',80);
INSERT INTO orders VALUES (1,1,'2026-12-01'),(2,2,'2026-12-03');
INSERT INTO order_item VALUES (1,1,5,10),(1,2,1,80),(2,1,2,10);
