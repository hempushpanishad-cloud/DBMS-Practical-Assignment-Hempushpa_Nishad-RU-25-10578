-- Name: <YOUR NAME>
-- Roll Number: <ROLL NO>
-- Unit Number: 5
-- Question Number: 5.3
-- Practical Title: Backup and Restore Verification
SELECT (SELECT count(*) FROM customer) AS customers, (SELECT count(*) FROM product) AS products,
       (SELECT count(*) FROM orders) AS orders, (SELECT count(*) FROM order_item) AS items;
SELECT order_id, SUM(quantity*unit_price) AS total FROM order_item GROUP BY order_id ORDER BY order_id;
