CREATE DATABASE AMAZON;
USE AMAZON;
-- TABLE CREATION
-- Create user table
CREATE TABLE USER1(
 user_id INT PRIMARY KEY  AUTO_INCREMENT,
 user_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) UNIQUE NOT NULL,
 registered_date DATE NOT NULL,
 membership ENUM ('Basic', 'Prime') DEFAULT 'Basic');
 
 -- Create Products table
CREATE TABLE PRODUCTS1(
 product_id INT PRIMARY KEY AUTO_INCREMENT,
 pro_name VARCHAR(200) NOT NULL,
 price DECIMAL(10, 2) NOT NULL,
 category VARCHAR(100) NOT NULL,
 stock INT NOT NULL);
 
 -- Create  Orders table
 CREATE TABLE ORDERS1(
 order_id INT PRIMARY KEY AUTO_INCREMENT,
 user_id INT,
 FOREIGN KEY(user_id) REFERENCES USER1(user_id),
 order_date DATE NOT NULL,
 total_amount DECIMAL(10, 2) NOT NULL);
 
  -- Create  OrderDetails table
CREATE TABLE ORDER_DETAILS1(
 order_details_id INT PRIMARY KEY AUTO_INCREMENT,
 product_id INT NOT NULL, 
 FOREIGN KEY(product_id) REFERENCES PRODUCTS1(product_id),
 quantity INT NOT NULL,
 order_id INT NOT NULL,
 FOREIGN KEY (order_id) REFERENCES ORDERS1(order_id)
 );
 
 -- INSERTING VALUES
 -- INSERT VALUES INTO user table
 INSERT INTO USER1 (user_name, email, registered_date, membership) VALUES
('Alice Johnson', 'alicejhonson.j@example.com', '2024-01-15', 'Prime'),
('Bob Smith', 'bobsmith.s@example.com', '2024-02-01', 'Basic'),
('Charlie Brown', 'charliebrown.b@example.com', '2024-03-10', 'Prime'),
('Daisy Ridley', 'daisyridley.r@example.com', '2024-04-12', 'Basic');
SELECT * FROM USER1;

-- INSERT VALUES INTO Products table
INSERT INTO PRODUCTS1 (pro_name, price, category, stock) VALUES
('Echo Dot', 49.99, 'Electronics', 120),
('Kindle Paperwhite', 129.99, 'Books', 50),
('Fire Stick', 39.99, 'Electronics', 80),
('Yoga Mat', 19.99, 'Fitness', 200),
('Wireless Mouse', 24.99, 'Electronics', 150);
SELECT * FROM PRODUCTS1;

-- INSERT VALUES INTO Orders table
INSERT INTO ORDERS1 (user_id, order_date, total_amount) VALUES
(1, '2024-05-01', 79.98),
(2, '2024-05-03', 129.99),
(1, '2024-05-04', 49.99),
(3, '2024-05-05', 24.99);
SELECT * FROM ORDERS1;

-- INSERT VALUES INTO OrderDetails table
INSERT INTO ORDER_DETAILS1 ( order_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 2, 1),
(3, 1, 1),
(4, 5, 1);
SELECT * FROM ORDER_DETAILS1;


-- Assignment Questions:
-- 1.List all customers who have made purchases  of more than $80.
	SELECT 
		USER1.user_name,USER1.email,
        SUM(ORDERS1.total_amount) AS total_spent
     FROM
		USER1
     JOIN 
		ORDERS1 ON USER1.user_id=ORDERS1.order_id
     GROUP BY
		USER1.user_id
     HAVING 
		total_spent>80;
        
-- 2.Retrieve all orders placed in the last 280 days along with the customer name and email.
SELECT 
	ORDERS1.order_date,ORDERS1.total_amount,USER1.user_name,USER1.email
FROM
	ORDERS1
JOIN 
	USER1
ON
	ORDERS1.user_id=USER1.user_id
WHERE 
	ORDERS1.order_date >= CURDATE() - INTERVAL 280 DAY;
    
 -- 3. Find the average product price for each category.
 SELECT 
	AVG(price) as Average_ProductPrice,category
FROM   
	PRODUCTS2
GROUP BY
	category;	

-- 4. List all customers who have purchased a product from the category Electronics.

	SELECT
		USER1.email, USER1.user_name
    FROM
		USER1
	JOIN
		ORDERS1 
    ON
		USER1.user_id=ORDERS1.user_id
    JOIN
		ORDER_DETAILS1 
    ON
		ORDERS1.order_id=ORDER_DETAILS1.order_id
    JOIN    
        PRODUCTS1
	ON 
		ORDER_DETAILS1.product_id =  PRODUCTS1.product_id
    WHERE 
		PRODUCTS1.category = 'Electronics';

-- 5.Find the total number of products sold and the total revenue generated for each product.
	SELECT 
		PRODUCTS1.pro_name AS Product_Name,
        SUM(ORDER_DETAILS1.quantity) AS Total_Quantity_Sold, 
		SUM(ORDER_DETAILS1.quantity *PRODUCTS1.price) AS total_revenue
   FROM
		ORDER_DETAILS1
   JOIN
		PRODUCTS1
   ON
		ORDER_DETAILS1.product_id =  PRODUCTS1.product_id
	GROUP BY 
		PRODUCTS1.product_id;     
        
 -- 6. Update the price of all products in the Books category, increasing it by 10%.
	SET SQL_SAFE_UPDATES = 0;
    SELECT * FROM PRODUCTS1;
    
	UPDATE
		PRODUCTS1
    SET 
		price=price * 1.10    
	WHERE
		category='Books';
        
   ALTER TABLE PRODUCTS1
   MODIFY price DECIMAL(10,3);
   
 -- 7. Remove all orders that were placed before 2020.  
	SELECT * FROM ORDERS1;
	DELETE FROM 
		ORDERS1    
	WHERE
		order_date < '2020-01-01';
        
-- 8. Fetch the order details, including customer name, product name, and quantity, for orders placed on 2024-5-01.
	
	SELECT 
		USER1.user_name,ORDERS1.order_id,ORDER_DETAILS1.quantity,PRODUCTS1.product_name
    FROM
		ORDERS1
    JOIN
		USER1 ON  ORDERS1.user_id=USER1.user_id
    JOIN
		ORDER_DETAILS1 ON  ORDERS1.order_id=ORDER_DETAILS1.order_id
	JOIN
		PRODUCTS1 ON ORDER_DETAILS1.product_id =PRODUCTS1.product_id
	WHERE 
		ORDERS1.order_date = '2024-5-01';
		
-- 9. Fetch all customers and the total number of orders they have placed.
    
     SELECT 
		USER1.user_name AS customer_name,USER1.email, COUNT(ORDERS1.order_id) AS total_orders
     FROM
		USER1
     LEFT JOIN
		ORDERS1 ON  USER1.user_id=ORDERS1.user_id
     GROUP BY  
		USER1.user_id;  
    
-- 10.  List all customers who purchased more than 3 units of any product, including the product name and total quantity purchased.
	
    SELECT 
		PRODUCTS1.product_name,SUM(ORDER_DETAILS1.quantity) AS TOTAL_QUANTITY,USER1.user_name
    FROM
		USER1
    JOIN
		ORDERS1 ON USER1.user_id =ORDERS1.user_id 
    JOIN
		ORDER_DETAILS1 ON ORDERS1.order_id=ORDER_DETAILS1.order_id
    JOIN
		PRODUCTS1 ON ORDER_DETAILS1.product_id =PRODUCTS1.product_id
    GROUP BY
		USER1.user_id,PRODUCTS1.product_id
    HAVING
		TOTAL_QUANTITY >1;
        
-- 11. Find the total revenue generated by each category along with the category name.

	SELECT 
		PRODUCTS2.category,
        SUM(ORDER_DETAILS1.quantity *PRODUCTS2.price) AS total_revenue
    FROM
		PRODUCTS2
	JOIN
		ORDER_DETAILS1 ON PRODUCTS2.product_id=ORDER_DETAILS1.product_id
    GROUP BY
		PRODUCTS2.category;
        
 SELECT * FROM PRODUCTS2;       
        
      