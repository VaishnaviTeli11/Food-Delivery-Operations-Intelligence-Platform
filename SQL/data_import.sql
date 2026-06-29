SELECT * FROM orders;
SELECT COUNT(*) FROM orders;


SET SQL_SAFE_UPDATES = 0;

UPDATE orders 
SET actual_delivery_minutes = NULL 
WHERE actual_delivery_minutes = 0
AND order_id > 0;

SET SQL_SAFE_UPDATES = 1;


/* SHOW CREATE TABLE restaurants;

SHOW VARIABLES LIKE 'secure_file_priv';*/

/*SHOW VARIABLES LIKE 'local_infile';*/
SET GLOBAL local_infile = ON;

LOAD DATA LOCAL INFILE 'C:/Food Delivery Intelligence/Data/support_tickets.csv'
INTO TABLE support_tickets
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;

/*SET SESSION sql_mode = '';*/

/*SET GLOBAL local_infile = ON;

LOAD DATA LOCAL INFILE 'C:/Food Delivery Intelligence/Data/order_items.csv'
IGNORE INTO TABLE order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES;
/*(restaurant_id, restaurant_name, area, cuisine, rating); */

-- Step 1: Increase precision on both price columns
ALTER TABLE order_items
MODIFY COLUMN unit_price DECIMAL(10,2),
MODIFY COLUMN total_price DECIMAL(10,2);

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE order_items;
SET FOREIGN_KEY_CHECKS = 1;

SET SESSION sql_mode = '';
SET GLOBAL local_infile = ON;

LOAD DATA LOCAL INFILE 'C:/Food Delivery Intelligence/Data/order_items.csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(order_item_id, order_id, item_id, quantity, @unit_price, @total_price)
SET unit_price = ROUND(@unit_price, 2),
    total_price = ROUND(@total_price, 2);

SELECT COUNT(*) FROM order_items;

 
-- Disable foreign key checks temporarily
/*SET FOREIGN_KEY_CHECKS = 0;

-- Truncate orders
TRUNCATE TABLE orders;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

SET SESSION sql_mode = '';
SET GLOBAL local_infile = ON;

LOAD DATA LOCAL INFILE 'C:/Food Delivery Intelligence/Data/orders.csv'
IGNORE INTO TABLE orders
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(order_id, customer_id, restaurant_id, rider_id, order_datetime, 
 order_status, payment_method, subtotal, delivery_fee, platform_fee, 
 discount, gst, total_amount, estimated_delivery_minutes, 
 @actual_del)
SET actual_delivery_minutes = NULLIF(@actual_del, '');*/


SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE deliveries;
SET FOREIGN_KEY_CHECKS = 1;

SET SESSION sql_mode = '';
SET GLOBAL local_infile = ON;

LOAD DATA LOCAL INFILE 'C:/Food Delivery Intelligence/Data/deliveries.csv'
INTO TABLE deliveries
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(delivery_id, order_id, driver_id, delivery_status, @delivery_time)
SET delivery_time_minutes = ROUND(@delivery_time, 0);

SELECT COUNT(*) FROM deliveries;