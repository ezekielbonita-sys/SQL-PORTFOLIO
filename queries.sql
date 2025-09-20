-- queries/01_basic_selects.sql
-- SELECT, WHERE, AND, OR, IN, BETWEEN, LIKE, DISTINCT
   SELECT DISTINCT customer_id
   FROM orders
   WHERE total BETWEEN 20 AND 200
         AND order_date >= '2025-01-01';
		 
-- queries/02_joins.sql
-- INNER JOIN
    SELECT o.order_id, c.email, p.product_name, oi.quantity
	FROM orders oi
	JOIN order_item oi
	   ON o.order_id = oi.order_id
	JOIN products p
	   ON p.product_id = oi.product_id
	JOIN customers c
	   ON c.customer_id = o.customer_id;
-- LEFT JOIN
    SELECT p.product_name, oi.quantity
	FROM products p
	LEFT JOIN order_items oi
	    ON p.product_id = oi.product_id;
		
-- queries/03_groupby_having.sql
-- GROUP BY , ORDER BY, HAVING
     SELECT customer_id, COUNT(*) AS num_orders, SUM(total) AS total_spent
	 FROM orders
	 GROUP BY customer_id 
	 HAVING SUM(total) > 50
	 ORDER BY total_spent DESC;
	 
-- queries/04_window_functions.sql
-- ROW_NUMBER window function
     SELECT order_id, customer_id,
	         ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date DESC) AS order_rank
	 FROM orders;
	 
-- queries/05_ctes_subqueries.sql
-- CTE
    WITH recent_orders AS (
	     SELECT * FROM orders
		 WHERE order_date >= DATE_SUB(CURRENT(), INTERVAL 30 DAY)
		 )
		 SELECT customer_id, COUNT(*) AS recent_count
		 FROM recent_ordersGROUP BY customer_id;
-- Subquery
    SELECT product_name, price
	FROM products 
	WHERE price > (SELECT AVG(price) FROM products);
	
-- queries/06_transactions,sql
-- TRANSACTION example
    START TRANSACTION;
	UPDATE products SET price = price + 2 WHERE product_id = 1;
	ROLLBACK; -- or COMMIT;
	
--queries/07_triggers_events.sql
-- TRIGGER TO LOG NEW ORDERS
       DELIMITER $$
	   CREATE TRIGGER trg_after_order_insert
	   AFTER INSERT ON orders
	   FOR EACH ROW
	   BEGIN
	      INSERT INTO order_item (order_id, product_id, quantity, unit_price)
		  VALUES (NEW.order_id, 1, 1, 0); -- sample action
		END$$
		DELIMITER ;
		
-- queries/08_misc_functions.sql
-- CASE, DATE, STRING functions
     SELECT order_id,
	         CASE WHEN total >= 100 THEN 'VIP'
	 ELSE 'Regular' END AS order_type
	        DATE_FORMAT(order_date, '%Y-%m-%d')
	AS order_day,
	       CONCAT(first_name, ' ', last_name) AS full_name
     FROM customers
	 JOIN orders USING(cutomer_id);