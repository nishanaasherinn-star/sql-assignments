DROP DATABASE IF EXISTS route_mart;
CREATE DATABASE route_mart;
USE route_mart;
CREATE TABLE products (
product_id INT PRIMARY KEY,
product_name VARCHAR(40) NOT NULL,
category VARCHAR(20) NOT NULL,
brand VARCHAR(30) NOT NULL,
price DECIMAL(8,2) NOT NULL,
stock INT NOT NULL,
rating DECIMAL(2,1),
launch_year INT
);
CREATE TABLE orders (
order_id INT PRIMARY KEY AUTO_INCREMENT,
customer_name VARCHAR(40) NOT NULL,
city VARCHAR(30) NOT NULL,
category VARCHAR(20) NOT NULL,
quantity INT NOT NULL,
amount DECIMAL(10,2) NOT NULL,
payment_mode ENUM('UPI','Card','Cash','Net Banking') NOT NULL,
order_date DATE NOT NULL,
status ENUM('Delivered','Shipped','Cancelled','Returned') NOT NULL
);
INSERT INTO products VALUES
(1,'Wireless Mouse','Electronics','Logitech',899.00,150,4.3,2022),
(2,'Bluetooth Speaker','Electronics','boAt',2499.00,80,4.1,2021),
(3,'Smart Watch','Electronics','Noise',3999.00,45,3.9,2023),
(4,'USB-C Cable','Electronics','Ambrane',299.00,400,4.0,2020),
(5,'Basmati Rice 5kg','Grocery','India Gate',650.00,200,4.6,2019),
(6,'Olive Oil 1L','Grocery','Figaro',899.00,90,4.2,2021),
(7,'Green Tea Box','Grocery','Tetley',220.00,300,4.4,2020),
(8,'Cotton T-Shirt','Clothing','Allen Solly',799.00,120,4.0,2022),
(9,'Denim Jeans','Clothing','Levis',2499.00,60,4.5,2021),
(10,'Running Shoes','Clothing','Puma',3499.00,35,4.2,2023),
(11,'Winter Jacket','Clothing','Wildcraft',4999.00,20,3.8,2022),
(12,'Non-stick Pan','Home','Prestige',1299.00,70,4.3,2020),
(13,'Table Lamp','Home','Philips',1599.00,55,4.1,2023),
(14,'Bedsheet Set','Home','Bombay Dyeing',1899.00,40,4.4,2022),
(15,'Water Bottle','Home','Milton',449.00,250,4.5,2019),
(16,'Gel Pens Pack','Stationery','Classmate',120.00,500,4.0,2021),
(17,'Notebook A4','Stationery','Camlin',85.00,800,3.9,2020),
(18,'Desk Organizer','Stationery','Solo',549.00,100,4.2,2023),
(19,'Wireless Keyboard','Electronics','Logitech',1799.00,65,4.4,2023),
(20,'Ground Coffee 250g','Grocery','Bru',380.00,180,4.3,2022);
INSERT INTO orders
(customer_name, city, category, quantity, amount, payment_mode, order_date, status) VALUES
('Arun Kumar','Trivandrum','Electronics',1,899,'UPI','2025-01-05','Delivered'),
('Meera Nair','Kochi','Grocery',3,1950,'Card','2025-01-08','Delivered'),
('Rahul Menon','Kochi','Clothing',2,1598,'UPI','2025-01-12','Delivered'),
('Sneha Pillai','Trivandrum','Home',1,1299,'Cash','2025-01-15','Cancelled'),
('Vishnu Prasad','Kozhikode','Electronics',2,4998,'Card','2025-01-20','Delivered'),
('Anjali Das','Bengaluru','Stationery',10,850,'UPI','2025-01-22','Delivered'),
('Farhan Ali','Chennai','Electronics',1,3999,'Net Banking','2025-02-02','Shipped'),
('Divya Raj','Kochi','Clothing',1,2499,'Card','2025-02-05','Returned'),
('Joseph Thomas','Kochi','Home',4,1796,'Cash','2025-02-09','Delivered'),
('Lakshmi Menon','Trivandrum','Grocery',5,1100,'UPI','2025-02-14','Delivered'),
('Kiran Babu','Kozhikode','Clothing',1,4999,'Card','2025-02-18','Delivered'),
('Neha Sharma','Bengaluru','Electronics',3,897,'UPI','2025-02-21','Delivered'),
('Sajith Kumar','Kochi','Stationery',20,1700,'Cash','2025-03-01','Delivered'),
('Reshma Joy','Trivandrum','Home',2,3198,'Net Banking','2025-03-04','Shipped'),
('Anand Krishnan','Chennai','Electronics',1,1799,'UPI','2025-03-08','Delivered'),
('Pooja Varma','Bengaluru','Clothing',3,2397,'Card','2025-03-11','Cancelled'),
('Gokul Raj','Kozhikode','Grocery',2,1300,'Cash','2025-03-15','Delivered'),
('Teena Mathew','Kochi','Electronics',1,2499,'UPI','2025-03-19','Delivered'),
('Imran Khan','Chennai','Clothing',1,3499,'Card','2025-03-22','Delivered'),
('Sreya Nambiar','Trivandrum','Stationery',5,425,'UPI','2025-03-25','Delivered'),
('Arun Kumar','Trivandrum','Home',1,1599,'Card','2025-04-02','Delivered'),
('Rahul Menon','Kochi','Grocery',4,880,'Cash','2025-04-06','Returned'),
('Farhan Ali','Chennai','Home',2,898,'UPI','2025-04-10','Delivered'),
('Meera Nair','Kochi','Electronics',1,3999,'Net Banking','2025-04-14','Delivered'),
('Divya Raj','Kochi','Stationery',8,680,'UPI','2025-04-18','Delivered'),
('Neha Sharma','Bengaluru','Grocery',2,760,'Card','2025-04-22','Shipped'),
('Vishnu Prasad','Kozhikode','Home',1,1899,'UPI','2025-04-25','Delivered'),
('Kiran Babu','Kozhikode','Electronics',2,3598,'Card','2025-05-03','Cancelled'),
('Lakshmi Menon','Trivandrum','Clothing',2,1598,'Cash','2025-05-07','Delivered'),
('Anjali Das','Bengaluru','Electronics',1,2499,'UPI','2025-05-12','Delivered');
-- ====================================================================================================================
-- -===================================================================================================================
-- ====================================================================================================================
-- 1. Displaying records – SELECT
-- Purpose: Retrieve all columns or selected columns from a table.
-- Solved example
-- Display all records from the products table.
-- SELECT * FROM products;
-- Practice Questions
-- 1. Display all records from the orders table.
select * from orders;
-- 2. Display only product name, brand and price from the products table.
select product_name,brand,price from products;
-- 3. Display only customer name, city and amount from the orders table.
select customer_name,city,amount from orders;
-- 4. Display product name, category and stock from the products table.
select product_name,category,stock from products;
-- ======================================================================================
-- ======================================================================================
-- 2. Filtering records – WHERE
-- Purpose: Display only records that satisfy a given condition.
-- Solved example
-- Display products that belong to the Electronics category.
-- SELECT *
-- FROM products
-- WHERE category = 'Electronics';
-- Practice Questions
-- 1. Display products that belong to the Grocery category.
SELECT * FROM products WHERE category = 'Grocery';
-- 2. Find products manufactured by Logitech.
select * from products where brand='logitech';
-- 3. Display products with a price greater than ■2,000.
SELECT * FROM products WHERE price > 2000;
-- 4. Find products with stock less than 100.
select * from products where stock<100;
-- 5. Display orders placed by customers from Kochi.
SELECT * FROM orders WHERE city = 'Kochi';
-- 6. Find orders where the payment mode is UPI.
SELECT * FROM orders WHERE payment_mode = 'UPI';
-- 7. Display orders with the status Cancelled.
SELECT * FROM orders WHERE status = 'Cancelled';
-- 8. Find orders placed after 1st March 2025.
SELECT * FROM orders WHERE order_date > '2025-03-01';
-- 9. Display products with a rating greater than 4.2.
SELECT * FROM products  WHERE rating > 4.2;
-- 10. Find orders where the quantity is greater than 2.
SELECT * FROM orders WHERE quantity > 2;
-- 11. Display products with a price between ■500 and ■2,500.
SELECT * FROM products WHERE price BETWEEN 500 AND 2500;
-- 12. Find orders placed in January 2025.
SELECT *
FROM orders WHERE order_date >= '2025-01-01' AND order_date < '2025-02-01';
-- 13. Display orders that are neither Cancelled nor Returned.
SELECT * FROM orders WHERE status NOT IN ('Cancelled', 'Returned');
-- ==============================================================================================
-- ==============================================================================================
-- 3. Sorting records – ORDER BY
-- Purpose: Arrange records in ascending or descending order.
-- Solved example
-- Display products from the lowest price to the highest price.
-- SELECT *
-- FROM products
-- ORDER BY price ASC;
-- Practice Questions
-- 1. Display products from highest price to lowest price.
SELECT * FROM products  ORDER BY price DESC;
-- 2. Arrange products alphabetically by product name.
SELECT * FROM products ORDER BY product_name ASC;
-- 3. Display orders from the oldest to the newest.
SELECT * FROM orders ORDER BY order_date ASC;
-- 4. Arrange orders based on amount, highest first.
SELECT * FROM orders ORDER BY amount DESC;
-- 5. Display products based on rating, highest first.
SELECT * FROM products ORDER BY rating DESC;
-- 6. Arrange customers alphabetically by name.
SELECT * FROM orders ORDER BY customer_name ASC;
-- 7. Display products based on stock, lowest first.
SELECT * FROM products ORDER BY stock ASC;
-- ======================================================================================================
-- ======================================================================================================
-- 4. Limiting records – LIMIT
-- Purpose: Display only a specific number of records.
-- Solved example
-- Display the 5 most expensive products.
-- SELECT *
-- FROM products
-- ORDER BY price DESC
-- LIMIT 5;
-- Practice Questions
-- 1. Display the 3 cheapest products.
SELECT * FROM products ORDER BY price ASC LIMIT 3;
-- 2. Display the 5 products with the highest stock.
SELECT * FROM products ORDER BY stock DESC LIMIT 5;
-- 3. Display the latest 5 orders.
SELECT * FROM orders ORDER BY order_date DESC LIMIT 5;
-- 4. Display the 3 orders with the highest amount.
SELECT * FROM orders ORDER BY order_date DESC LIMIT 5;
-- 5. Display any 5 records from the orders table.
SELECT *FROM orders LIMIT 5;
-- 6. Find the 3 products with the lowest ratings.
SELECT * FROM products ORDER BY rating ASC LIMIT 3;
-- ===============================================================================================================
-- ================================================================================================================
-- 5. Grouping records – GROUP BY
-- Purpose: Group similar records and perform calculations using COUNT(), SUM(), AVG(), MAX() and MIN().
-- Solved example
-- Find the number of products available in each category.
-- SELECT category, COUNT(*) AS total_products
-- FROM products
-- GROUP BY category;
-- Practice Questions
-- 1. Find the number of products available under each brand.
SELECT brand, COUNT(*) AS total_products FROM products GROUP BY brand;
-- 2. Find the average price of products in each category.
SELECT category, AVG(price) AS average_price FROM products GROUP BY category;
-- 3. Calculate the total stock available under each category.
SELECT category, SUM(stock) AS total_stock FROM products GROUP BY category;
-- 4. Find the highest-priced product in each category.
SELECT category, MAX(price) AS highest_price FROM products GROUP BY category;
-- 5. Count the number of orders placed from each city.
SELECT city, COUNT(*) AS total_orders FROM orders GROUP BY city;
-- 6. Find the total order amount for each payment mode.
SELECT payment_mode, SUM(amount) AS total_amount FROM orders GROUP BY payment_mode;
-- 7. Count the number of orders under each status.
SELECT status, COUNT(*) AS total_orders FROM orders GROUP BY status;
-- 8. Find the total quantity ordered in each category.
SELECT category, SUM(quantity) AS total_quantity FROM orders GROUP BY category;
-- 9. Find the total amount spent by each customer.
SELECT customer_name, SUM(amount) AS total_spent FROM orders GROUP BY customer_name;
-- 10. Find the average order amount for each city.
SELECT city, AVG(amount) AS average_order_amount FROM orders GROUP BY city;
-- 11. Count the number of products launched in each year.
SELECT YEAR(launch_year) AS launch_year, COUNT(*) AS total_products FROM products GROUP BY YEAR(launch_year);
-- 12. Find the total quantity ordered by each customer.
SELECT customer_name, SUM(quantity) AS total_quantity FROM orders GROUP BY customer_name;
-- ==============================================================================================================
-- ==============================================================================================================
-- 6. Filtering grouped results – HAVING
-- Purpose: Display only groups that satisfy a condition after grouping.
-- Solved example
-- Find cities that have received more than 5 orders.
-- SELECT city, COUNT(*) AS total_orders
-- FROM orders
-- GROUP BY city
-- HAVING COUNT(*) > 5;
-- Practice Questions
-- 1. Find categories having more than 3 products.
SELECT category, COUNT(*) AS total_products FROM products GROUP BY category HAVING COUNT(*) > 3;
-- 2. Find brands having more than 1 product.
SELECT brand, COUNT(*) AS total_products FROM products GROUP BY brand HAVING COUNT(*) > 1;
-- 3. Display cities having more than 3 orders.
SELECT city, COUNT(*) AS total_orders FROM orders GROUP BY city HAVING COUNT(*) > 3;
-- 4. Find payment modes where the total order amount is greater than ■5,000.
SELECT payment_mode, SUM(amount) AS total_amount FROM orders GROUP BY payment_mode HAVING SUM(amount) > 5000;
-- 5. Display categories where the average product rating is greater than 4.2.
SELECT category, AVG(rating) AS average_rating FROM products GROUP BY category HAVING AVG(rating) > 4.2;
-- 6. Find customers who have placed more than 2 orders.
SELECT customer_id, COUNT(*) AS total_orders FROM orders GROUP BY customer_id HAVING COUNT(*) > 2;
-- 7. Display cities where the total order amount is greater than ■5,000.
SELECT city, SUM(amount) AS total_amount FROM orders GROUP BY city HAVING SUM(amount) > 5000;
-- 8. Find categories where the total stock is greater than 200.
SELECT category, SUM(stock) AS total_stock FROM products GROUP BY category HAVING SUM(stock) > 200;
-- 9. Display customers whose total ordered quantity is greater than 5
SELECT customer_name, SUM(quantity) AS total_quantity FROM orders GROUP BY customer_name HAVING SUM(quantity) > 5;
-- ==============================================================================================================================
-- ==============================================================================================================================
-- 7. Combining WHERE, GROUP BY and HAVING
-- Purpose: First filter individual records, then group the filtered records, and finally filter the groups.
-- Solved example
-- Find cities having more than 2 Delivered orders.
-- SELECT city, COUNT(*) AS total_orders
-- FROM orders
-- WHERE status = 'Delivered'
-- GROUP BY city
-- HAVING COUNT(*) > 2;
-- WHERE – Consider only Delivered orders.
-- GROUP BY – Group the orders city-wise.
-- HAVING – Display cities with more than 2 orders.

-- Practice Questions
-- 1. Find the number of orders placed by each city using only UPI payments.
select city, count(*) as total_orders from orders where payment_mode='upi' group by city;
-- 2. Display cities having more than 2 UPI orders.
select city, count(*) as total_orders from orders where payment_mode='upi' group by city having count(*)>=2;
-- 3. Find the total order amount for each city, considering only Delivered orders.
select city ,sum(amount) as total_order_amount from orders where status='delivered' group by city;
-- 4. Display cities where the total amount of Delivered orders is greater than ■3,000.
select city,sum(amount) from orders where status ='delivered' group by city having sum(amount)>3000;
-- 5. Find the total quantity ordered in each category, considering only Delivered orders.
select category,count(quantity) from orders where status='delivered' group by category;
-- 6. Display categories where the total Delivered quantity is greater than 5.
select category,count(quantity) from orders where status='delivered' group by category having count(quantity)>5;
-- 7. Find the number of orders placed by each customer after 1st March 2025.
SELECT customer_name, COUNT(*) AS total_orders FROM orders WHERE order_date > '2025-03-01' GROUP BY customer_name;
-- 8. Display customers who have placed more than 1 order after 1st March 2025.
SELECT customer_name, COUNT(*) AS total_orders FROM orders WHERE order_date > '2025-03-01' GROUP BY customer_name HAVING COUNT(*) >1;
-- 9. Find the average order amount for each payment mode, considering only Delivered orders.
SELECT payment_mode, AVG(amount) AS average_amount FROM orders WHERE status ='Delivered' GROUP BY payment_mode;
-- 10. Display payment modes where the average amount of Delivered orders is greater than ■1,000.
SELECT payment_mode, AVG(amount) AS average_amount FROM orders WHERE status = 'Delivered' GROUP BY payment_mode HAVING AVG(amount) > 1000;
-- 11. Find the total quantity ordered by each customer from Kochi.
SELECT customer_name, SUM(quantity) AS total_quantity FROM orders WHERE city = 'Kochi' GROUP BY customer_name;
-- 12. Display customers from Kochi whose total ordered quantity is greater than 3.
SELECT customer_name, SUM(quantity) AS total_quantity FROM orders WHERE city = 'Kochi' GROUP BY customer_name HAVING SUM(quantity) > 3;
-- 13. Find the number of orders for each city, excluding Cancelled orders.
SELECT city, COUNT(*) AS total_orders FROM orders WHERE status <> 'Cancelled' GROUP BY city;
-- 14. Display cities having more than 3 orders, excluding Cancelled orders.
SELECT city, COUNT(*) AS total_orders FROM orders WHERE status <> 'Cancelled' GROUP BY city HAVING COUNT(*) > 3;
-- 15. Find the total order amount for each category, considering only orders placed during January and February 2025.
SELECT category, SUM(amount) AS total_amount FROM orders WHERE order_date >= '2025-01-01' AND order_date < '2025-03-01' GROUP BY category;
-- =====================================================================================================
-- =======================================================================================================
-- 8. Mixed Practice – Identify the required clauses
-- Purpose: No hints are given. Read each requirement and decide which SQL clauses are needed.
-- 1. Find the 3 most expensive Electronics products.
SELECT * FROM products WHERE category = 'Electronics' ORDER BY price DESC LIMIT 3;
-- 2. Display the 5 latest orders placed by customers from Kochi.
SELECT * FROM orders WHERE city = 'Kochi' ORDER BY order_date DESC LIMIT 5;
-- 3. Find the total quantity ordered by each customer and arrange the results from highest to lowest.
SELECT customer_name, SUM(quantity) AS total_quantity FROM orders GROUP BY customer_name ORDER BY total_quantity DESC;
-- 4. Display categories having an average product price greater than ■1,000.
SELECT category, AVG(price) AS average_price FROM products GROUP BY category HAVING AVG(price) > 1000;
-- 5. Find the top 3 cities based on the number of orders.
SELECT city, COUNT(*) AS total_orders FROM orders GROUP BY city ORDER BY total_orders DESC LIMIT 3;
-- 6. Display the 3 brands having the highest average product rating.
SELECT brand, AVG(rating) AS average_rating FROM products GROUP BY brand ORDER BY average_rating DESC LIMIT 3;
-- 7. Find the total order amount for each city, but display only cities with an amount above ■5,000.
SELECT city, SUM(amount) AS total_amount FROM orders GROUP BY city HAVING SUM(amount) > 5000;
-- 8. Find the 5 customers who have spent the highest total amount.
SELECT customer_name, SUM(amount) AS total_spent  from orders GROUP BY customer_name ORDER BY total_spent DESC LIMIT 5;
-- 9. Display the number of Delivered orders for each city.
SELECT city, COUNT(*) AS total_orders FROM orders WHERE status = 'Delivered' GROUP BY city;
-- 10. Find the categories with more than 2 Delivered orders.
SELECT category, COUNT(*) AS total_orders FROM orders WHERE status = 'Delivered' GROUP BY category HAVING COUNT(*) > 2;
-- 11. Display the 3 products with the lowest ratings.
SELECT * FROM products ORDER BY rating ASC LIMIT 3;
-- 12. Find customers whose total ordered quantity is greater than 5.
SELECT customer_id, SUM(quantity) AS total_quantity FROM orders GROUP BY customer_id HAVING SUM(quantity) > 5;
-- 13. Display the monthly total order amount, arranged from highest to lowest.
SELECT DATE_FORMAT(order_date, '%Y-%m') AS order_month, SUM(amount) AS total_amount FROM orders GROUP BY DATE_FORMAT(order_date, '%Y-%m') ORDER BY total_amount DESC;
-- 14. Find the city with the highest number of Cancelled orders.
SELECT city, COUNT(*) AS total_cancelled FROM orders WHERE status = 'Cancelled' GROUP BY city ORDER BY total_cancelled DESC LIMIT 1;
-- 15. Display the top 3 categories based on total quantity ordered.
SELECT category, SUM(quantity) AS total_quantity FROM orders GROUP BY category ORDER BY total_quantity DESC
LIMIT 3;
-- 16. Find the top 3 customers based on their total spending on UPI orders.
SELECT customer_name, SUM(amount) AS total_spent FROM orders WHERE payment_mode = 'UPI' GROUP BY customer_name ORDER BY total_spent DESC LIMIT 3;
-- 17. Display cities having more than 2 orders with an amount greater than ■1,000.
SELECT city, COUNT(*) AS total_orders FROM orders WHERE amount > 1000 GROUP BY city HAVING COUNT(*) > 2;
-- 18. Find categories with an average order amount greater than ■2,000, considering only Delivered orders.
SELECT category, AVG(amount) AS average_amount FROM orders WHERE status = 'Delivered' GROUP BY category HAVING AVG(amount) > 2000;
-- 19. Display the 3 customers with the highest total spending, excluding Cancelled orders.
SELECT customer_name, SUM(amount) AS total_spent FROM orders WHERE status <> 'Cancelled' GROUP BY customer_name ORDER BY total_spent DESC LIMIT 3;
-- 20. Find payment modes having more than 2 orders placed in January 2025.
SELECT payment_mode, COUNT(*) AS total_orders FROM orders WHERE order_date >= '2025-01-01' AND order_date < '2025-02-01' GROUP BY payment_mode HAVING COUNT(*) > 2;
-- =========================================================================================================================================================================
-- =========================================================================================================================================================================
-- =========================================================================================================================================================================
