CREATE DATABASE metro_mobiles;
USE metro_mobiles;
CREATE TABLE phones (
phone_id INT PRIMARY KEY,
brand VARCHAR(30) NOT NULL,
model VARCHAR(50) NOT NULL,
price DECIMAL(10,2) NOT NULL,
stock INT DEFAULT 10
);
INSERT INTO phones (phone_id, brand, model, price, stock)
VALUES
(1, 'Samsung', 'Galaxy M14', 13999.00, 25),
(2, 'Redmi', 'Note 12', 15999.00, 18),
(4, 'Vivo', 'Y28', 12499.00, 12),
(5, 'Oppo', 'A58', 14999.00, 8),
(6, 'Apple', 'iPhone 13', 47999.00, 5);
INSERT INTO phones (phone_id, brand, model, price)
VALUES (3, 'Realme', 'Narzo 60', 17999.00);
CREATE TABLE old_stock (
item_id INT,
item_name VARCHAR(30)
);
INSERT INTO old_stock
VALUES (1, 'Phone Case'), (2, 'Screen Guard'), (3, 'Charger');
CREATE TABLE temp_list (
item_id INT,
item_name VARCHAR(30)
);
INSERT INTO temp_list
VALUES (1, 'Earphones'), (2, 'Power Bank'), (3, 'Data Cable');
-- =========================================================================================
-- Tasks
-- 1. Show everything stored in the phones table.
SELECT * FROM phones;
-- 2. The owner has some changes. After each one, show the table to check the result:
UPDATE phones
SET price = 14999.00 WHERE brand = 'Redmi Note 12';
SELECT * FROM phones;
-- • The price of the Redmi Note 12 is now 14999.00. The stock of the Vivo Y28 is now 20.
UPDATE phones
SET stock = 20 WHERE brand= 'Vivo Y28';
SELECT * FROM phones;
-- • The Oppo A58 has a new price of 13999.00 and new stock of 15. Change both in one-- command.
UPDATE phones
SET price = 13999.00,
    stock = 15
WHERE brand = 'Oppo A58';
SELECT * FROM phones;
-- • Increase the price of every phone by 500.
UPDATE phones
SET price = price + 500;
SELECT * FROM phones;
-- 3. The Vivo Y28 has been discontinued. Remove it from the table and show the table.
UPDATE phones
SET price = price + 500;

SELECT * FROM phones;
-- 4. The shop has stopped selling Oppo phones. Remove all Oppo phones and show the table.
DELETE FROM phones
WHERE brand = 'Oppo';

SELECT * FROM phones;
-- 5. Remove all rows from old_stock in a way that is fast and keeps the table. Show the table and
-- check its structure to confirm it still exists.
TRUNCATE TABLE old_stock;

SELECT * FROM old_stock;

DESCRIBE old_stock;
-- 6. Remove all rows from temp_list in a way that would also let you choose which rows to
-- remove. Show the table and check its structure.
DELETE FROM temp_list;

SELECT * FROM temp_list;

DESCRIBE temp_list;
-- 7. Remove the temp_list table completely. Then try to show its data and write down the error
-- you get.
DROP TABLE temp_list;
-- 8. At the end of your file, write one line each as comments on how DELETE, TRUNCATE and
-- DROP are different.
-- DELETE: Removes selected rows or all rows from a table but keeps the table structure.

-- TRUNCATE: Removes all rows from a table quickly but keeps the table structure.

-- DROP: Removes the entire table, including its structure and data.
