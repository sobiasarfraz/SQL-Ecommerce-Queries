--  Fetch full names, email, and account creation date of all customers, sorted by last name.
SELECT concat(first_name,' ' , last_name) AS full_names,  email, created_at 
FROM customers 
ORDER BY last_name ;

-- List all products with low stock (less than 20 units) to identify items needing restocking.
SELECT product_name , price, stock_quantity
FROM products
WHERE stock_quantity < 20 ;

--  Retrieve orders where the total amount is greater than 1000 to track high-value transactions.
SELECT customer_id, order_id, total_amount , status
FROM orders 
WHERE total_amount > 1000;

--  Find orders that have no associated items (possible data inconsistency or incomplete order).
SELECT o.order_id, o.status from orders AS o
LEFT JOIN order_items  AS oi
ON o.order_id = oi.order_id
WHERE oi.order_item_id IS NULL ;


-- Check if total amount in orders matches the actual item prices
-- Helps find mistakes in order totals
SELECT O.order_id, O.total_amount, SUM(oi.quantity * oi.price) AS calculate_price
FROM orders AS o
INNER JOIN order_items AS oi 
ON  o.order_id = oi.order_id
GROUP BY o.order_id, o.total_amount
having o.total_amount != calculate_price;

--  Identify customers who have never placed an order (useful for marketing or engagement tracking).
select c.customer_id, c.first_name, c.last_name, c.email
from customers AS c
LEFT JOIN orders AS o
ON c.customer_id = O.customer_id
WHERE o.order_id IS NULL ;

--  For all completed orders, show order ID, customer name, status, and total number of items in that order.
SELECT O.order_id, concat(c.first_name,' ', c.last_name) AS customer_full_name, o.status , SUM(oi.quantity) AS total_items
FROM orders AS o
INNER JOIN customers AS c ON o.customer_id = c.customer_id
INNER JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY o.order_id, customer_full_name, o.status;


--  Show all orders from the last 30 days, how many days ago they were placed,
-- and categorize them as 'recent', 'old', or 'very old' using a CASE expression.
SELECT order_id, order_date, DATEDIFF(NOW(), order_date) AS days_ago,
CASE
WHEN DATEDIFF(NOW(), order_date) <= 7  THEN 'recent'
when DATEDIFF(NOW(), order_date) <= 30 THEN 'old' 
ELSE 'very old'
END AS order_age
from orders
where order_date >= date_sub(now(), INTERVAL 30 DAY) ;








