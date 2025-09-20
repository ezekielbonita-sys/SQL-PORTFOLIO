-- Create the database and tables
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

CREATE TABLE customers (
      customer_id INT AUTO_INCREMENT PRIMARY KEY,
	  email VARCHAR(225) NOT NULL UNIQUE,
	  first_name VARCHAR(100),
	  last_name VARCHAR(100),
	  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
       product_id INT AUTO_INCREMENT PRIMARY KEY,
	   product_name VARCHAR(225) NOT NULL,
	   price DECIMAL(10, 2) NOT NULL,
	   created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
       order_id INT AUTO_INCREMENT PRIMARY KEY,
	   customer_id INT NOT NULL,
	   order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
	   total DECIMAL(12, 2),
	   FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
       order_item_id INT AUTO_INCREMENT PRIMARY KEY,
	   order_id INT NOT NULL,
	   product_id INT NOT NULL,
	   quantity INT NOT NULL,
	   unit_price DECIMAL(10, 2) NOT NULL,
	   FOREIGN KEY (order_id) REFERENCES orders(order_id),
	   FOREIGN KEY (product_id) REFERENCES products(product_id)
);