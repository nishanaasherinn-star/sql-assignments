-- Tasks
-- Part A: Exploring the Store
-- 1. You have just connected to the server. List all the databases available on it.
SHOW DATABASES;
-- 2. After running the setup, check which tables exist inside route_mart.
USE route_mart;
SHOW TABLES;
-- 3. Check the structure of the products table: its column names, data types and which column is the key-- 
DESCRIBE products;
-- Check the structure of the orders table and find which columns cannot be left empty.
DESCRIBE orders;
-- Display the complete products table.
SELECT * FROM products;
-- Show only product name, brand and price of every product.
SELECT product_name, brand, price FROM products;
--  Show each product's name along with its price after a flat ₹100 discount
SELECT  product_name, price, price - 100 AS discounted_price FROM products;
-- Show the customer name, city and amount for every order.
SELECT customer_name,city,amount FROM orders;
-- Part B: Finding the Right Records
-- 9. List all products in the Electronics category.
select * from products where category='electronics';
-- 10. Find the products that cost less than ₹500.
select * from products where  price<500;
-- 11. Find Logitech products that cost more than ₹1,000.
SELECT * FROM products WHERE brand = 'Logitech' AND price > 1000;
-- 12. Show products that belong to either the Clothing or Home category.
select * from products where category='clothing' or category='home'; 
-- 13. Show every product except those in Grocery.
select * from products where  not category ='grocery';
-- 14. Find Electronics products that are rated above 4.2 and have fewer than 100 units in stock.
SELECT * FROM products WHERE category = 'Electronics' AND rating > 4.2 AND stock < 100;
-- 15. Show products priced between ₹500 and ₹2,000.
SELECT * FROM products WHERE price BETWEEN 500 AND 2000;
-- 16. Show products made by Logitech, Puma, Prestige or Philips.
SELECT * FROM products WHERE brand IN ('Logitech', 'Puma', 'Prestige', 'Philips');
-- 17. Find delivered orders from Kochi or Chennai where the amount is above ₹1,500.
SELECT * FROM orders WHERE status = 'Delivered' AND city IN ('Kochi', 'Chennai') AND amount > 1500;
-- 18. Find orders paid by UPI or Card with an amount between ₹1,000 and ₹3,000.
SELECT * FROM orders WHERE payment_mode IN ('UPI', 'Card') AND amount BETWEEN 1000 AND 3000;
-- 19. Show all orders that were not delivered.
SELECT * FROM orders WHERE status != 'Delivered';
-- 20. Show orders placed between 1 February 2025 and 31 March 2025.
SELECT * FROM orders WHERE order_date BETWEEN '2025-02-01' AND '2025-03-31';
-- 21. Show the orders placed by Arun Kumar, Meera Nair or Neha Sharma.
SELECT *
FROM orders WHERE status NOT IN ('Cancelled', 'Returned') AND quantity >= 2 AND city != 'Kochi';
-- 22. Find orders that were neither cancelled nor returned, with a quantity of at least 2, and not from Kochi.
SELECT * FROM orders WHERE status NOT IN ('Cancelled', 'Returned') AND quantity >= 2 AND city != 'Kochi';
-- Part C: Sorting and Top Lists
-- 23. Show all products from the most expensive to the cheapest.
SELECT * FROM products ORDER BY price DESC;
-- 24. Show products arranged by category from A to Z, and within each category, the highest rated first.
SELECT * FROM products ORDER BY category ASC, rating DESC;
-- 25. Show the 5 most expensive products.
SELECT * FROM products ORDER BY price DESC LIMIT 5;
-- 26. Show the 3 cheapest Electronics products.
SELECT * FROM products WHERE category = 'Electronics' ORDER BY price ASC LIMIT 3;
-- 27. Show the 5 products with the highest stock, along with their names and stock.
SELECT product_name, stock FROM products ORDER BY stock DESC LIMIT 5;
-- 28. Show the 5 most recent orders.
SELECT * FROM orders ORDER BY order_date DESC LIMIT 5;
-- 29. Show the 3 largest delivered orders by amount.
SELECT * FROM orders WHERE status = 'Delivered' ORDER BY amount DESC LIMIT 3;
-- Part D: Business Numbers
-- 30. How many products does the store sell?
SELECT COUNT(*) AS total_products FROM products;
-- 31. How many orders have been placed so far?
SELECT COUNT(*) AS total_orders FROM orders;
-- 32. What is the total amount earned from delivered orders?
SELECT SUM(amount) AS total_delivered_amount FROM orders WHERE status = 'Delivered';
-- 33. What is the average price of products in the Home category?
SELECT AVG(price) AS average_price FROM products WHERE category = 'Home';
-- 34. What are the highest and lowest prices in the Clothing category?
SELECT MAX(price) AS highest_price, MIN(price) AS lowest_price FROM products WHERE category = 'Clothing';
-- 35. How many units are in stock across all products?
SELECT SUM(stock) AS total_stock FROM products;
-- 36. What is the average rating of Electronics products?
SELECT AVG(rating) AS average_rating FROM products WHERE category = 'Electronics';
-- 37. For orders from Bengaluru, find how many there are and the total amount.
SELECT COUNT(*) AS total_orders, SUM(amount) AS total_amount FROM orders WHERE city = 'Bengaluru';
-- 38. How many units were ordered in total through UPI payments?
SELECT SUM(quantity) AS total_units FROM orders WHERE payment_method = 'UPI';
-- Part E: Summaries and Reports
-- 39. Show how many products are in each category.
SELECT category, COUNT(*) AS total_products FROM products GROUP BY category;
-- 40. Show the average product price in each category.
SELECT category, AVG(price) AS average_price FROM products GROUP BY category;
-- 41. Show the highest and lowest priced product in each category.
SELECT category, MAX(price) AS highest_price, MIN(price) AS lowest_price FROM products GROUP BY category;
-- 42. Show the total stock available in each category.
SELECT category, SUM(stock) AS total_stock FROM products GROUP BY category;
-- 43. Show how many orders came from each city.
SELECT city, COUNT(*) AS total_orders FROM orders GROUP BY city;
-- 44. Show the total amount of delivered orders for each city.
SELECT city, SUM(amount) AS total_amount FROM orders WHERE status = 'Delivered' GROUP BY city;
-- 45. For each payment mode, show the number of orders and the total amount.
SELECT payment_mode, COUNT(*) AS total_orders, SUM(amount) AS total_amount FROM orders GROUP BY payment_mode;
-- 46. Show how many orders are in each status (delivered, shipped, cancelled, returned).
SELECT status, COUNT(*) AS total_orders FROM orders GROUP BY status;
-- 47. Show each customer's total spending, with the biggest spender first.
SELECT customer_name, SUM(amount) AS total_spending FROM orders GROUP BY customer_name ORDER BY total_spending DESC;
-- 48. Show the 3 cities with the most delivered orders, highest first.
SELECT city, COUNT(*) AS total_delivered_orders FROM orders WHERE status = 'Delivered' GROUP BY city ORDER BY total_delivered_orders DESC LIMIT 3;
-- 49. For each category, show the total units sold in delivered orders, from highest to lowest.
SELECT category, SUM(quantity) AS total_units_sold FROM orders INNER JOIN products ON orders.product_id = products.product_id WHERE orders.status = 'Delivered'
GROUP BY category ORDER BY total_units_sold DESC;
-- 50. Considering only Kochi and Trivandrum orders, show the total amount for each payment mode.
SELECT payment_mode, SUM(amount) AS total_amount FROM orders WHERE city IN ('Kochi', 'Trivandrum') GROUP BY payment_mode;
