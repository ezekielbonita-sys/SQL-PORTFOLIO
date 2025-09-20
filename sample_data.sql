USE ecommerce;

INSERT INTO customers (email, first_name, last_name)
VALUES ('ade@gamil.com', 'Ade', 'Ola'),
       ('joy@gmail.com', 'Joy', 'Okoro'),
	   ('peace@gmail.com', 'Peace', 'Paul'),
	   ('may@gmail.com', 'May', 'Meyer'),
	   ('mary@gmail.com', 'Mary', 'Ann');
	   
INSERT INTO products (product_name, price)
VALUES ('T-Shirt', 12.99),
       ('Headphones', 89.50),
	   ('Exercise-Book', 39.00),
	   ('Pen', 10.00),
	   ('Chalk', 15.00),
	   ('Biscuit', 12.00);
	   
INSERT INTO orders (customer_id, total)
VALUES (1, 102.49),
       (2, 39.00),
	   (3, 100.00),
	   (4, 101.00),
	   (5, 89.00);
	   
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
VALUES (1, 1, 2, 12.99),
       (1, 2, 1, 89.50),
	   (2, 3, 1, 39.00),
	   (3, 4, 4, 99.00),
	   (1, 5, 3, 35.50);