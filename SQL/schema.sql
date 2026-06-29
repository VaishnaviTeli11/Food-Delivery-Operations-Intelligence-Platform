DROP DATABASE IF EXISTS food_delivery_db;

CREATE DATABASE food_delivery_db;

USE food_delivery_db;

/*=============================================================
 Project Name : Food Delivery Operations Intelligence Platform
 Author       : Vaishnavi Teli
 Database     : food_delivery_db
 MySQL        : 8.0
=============================================================*/

USE food_delivery_db;

-- =====================================================
-- CUSTOMERS
-- =====================================================

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

-- =====================================================
-- RESTAURANTS
-- =====================================================

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(120),
    area VARCHAR(100),
    cuisine VARCHAR(50),
    rating DECIMAL(3,2)
);

-- =====================================================
-- RIDERS
-- =====================================================

CREATE TABLE riders (
    rider_id INT PRIMARY KEY,
    rider_name VARCHAR(100),
    vehicle_type VARCHAR(30),
    rating DECIMAL(3,2),
    completed_deliveries INT
);

-- =====================================================
-- MENU ITEMS
-- =====================================================

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(120),
    price DECIMAL(10,2),
    food_type VARCHAR(30),
    is_available BOOLEAN,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
);

-- =====================================================
-- ORDERS
-- =====================================================

CREATE TABLE orders (

    order_id INT PRIMARY KEY,

    customer_id INT,

    restaurant_id INT,

    rider_id INT,

    order_datetime DATETIME,

    order_status VARCHAR(30),

    payment_method VARCHAR(30),

    subtotal DECIMAL(10,2),

    delivery_fee DECIMAL(10,2),

    platform_fee DECIMAL(10,2),

    discount DECIMAL(10,2),

    gst DECIMAL(10,2),

    total_amount DECIMAL(10,2),

    estimated_delivery_minutes INT,

    actual_delivery_minutes INT,

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (restaurant_id)
        REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (rider_id)
        REFERENCES riders(rider_id)
);

-- =====================================================
-- ORDER ITEMS
-- =====================================================

CREATE TABLE order_items (

    order_item_id INT PRIMARY KEY,

    order_id INT,

    item_id INT,

    quantity INT,

    unit_price DECIMAL(10,2),

    total_price DECIMAL(10,2),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (item_id)
        REFERENCES menu_items(item_id)
);

-- =====================================================
-- PAYMENTS
-- =====================================================

CREATE TABLE payments (

    payment_id INT PRIMARY KEY,

    order_id INT,

    payment_method VARCHAR(30),

    amount DECIMAL(10,2),

    payment_status VARCHAR(30),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- =====================================================
-- DELIVERIES
-- =====================================================

CREATE TABLE deliveries (

    delivery_id INT PRIMARY KEY,

    order_id INT,

    driver_id INT,

    delivery_status VARCHAR(30),

    delivery_time_minutes INT,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id),

    FOREIGN KEY (driver_id)
        REFERENCES riders(rider_id)
);

-- =====================================================
-- RATINGS
-- =====================================================

CREATE TABLE ratings (

    rating_id INT PRIMARY KEY,

    order_id INT,

    rating INT,

    review TEXT,

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

-- =====================================================
-- SUPPORT TICKETS
-- =====================================================

CREATE TABLE support_tickets (

    ticket_id INT PRIMARY KEY,

    order_id INT,

    issue_type VARCHAR(50),

    ticket_status VARCHAR(30),

    FOREIGN KEY (order_id)
        REFERENCES orders(order_id)
);

SHOW CREATE TABLE customers;
SHOW CREATE TABLE restaurants;
SHOW CREATE TABLE menu_items;
SHOW CREATE TABLE orders;
SHOW CREATE TABLE order_items;
SHOW CREATE TABLE payments;
SHOW CREATE TABLE riders;