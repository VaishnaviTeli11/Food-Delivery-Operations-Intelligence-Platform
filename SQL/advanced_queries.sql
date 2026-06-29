-- ============================================================
-- FOOD DELIVERY INTELLIGENCE
-- advanced_queries.sql
-- Part 1: Advanced Joins, Subqueries & EXISTS
-- ============================================================

USE food_delivery_db;

-- 1. Customers Who Spent More Than the Average Customer
-- Concept: Subquery + GROUP BY
SELECT
c.customer_id,
c.customer_name,
ROUND(SUM(o.total_amount),2) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING SUM(o.total_amount) >
(
SELECT AVG(customer_total)
FROM
(
SELECT SUM(total_amount) AS customer_total
FROM orders
GROUP BY customer_id
) AS avg_table
);

-- 2. Restaurants With Above Average Rating
-- Concept: Scalar Subquery
SELECT
restaurant_name,
cuisine,
rating
FROM restaurants
WHERE rating >
(
SELECT AVG(rating)
FROM restaurants
)
ORDER BY rating DESC;

-- 3. Most Expensive Menu Item From Every Restaurant
-- Concept: Correlated Subquery
SELECT
m.restaurant_id,
r.restaurant_name,
m.item_name,
m.price
FROM menu_items m
JOIN restaurants r
ON m.restaurant_id = r.restaurant_id
WHERE m.price =
(
SELECT MAX(price)
FROM menu_items
WHERE restaurant_id = m.restaurant_id
);

-- 4. Customers Who Have Never Placed an Order
-- Concept: NOT EXISTS
SELECT
customer_id,
customer_name
FROM customers c
WHERE NOT EXISTS
(
SELECT 1
FROM orders o
WHERE o.customer_id = c.customer_id
);

-- 5. Restaurants That Have Received Orders
-- Concept: EXISTS
SELECT
restaurant_id,
restaurant_name
FROM restaurants r
WHERE EXISTS
(
SELECT 1
FROM orders o
WHERE o.restaurant_id = r.restaurant_id
);

-- 6. Riders Who Delivered More Orders Than Average
-- Concept: Nested Subquery
SELECT
rider_id,
rider_name,
completed_deliveries
FROM riders
WHERE completed_deliveries >
(
SELECT AVG(completed_deliveries)
FROM riders
);

-- 7. Customers Ordering From Multiple Restaurants
-- Concept: HAVING
SELECT
c.customer_id,
c.customer_name,
COUNT(DISTINCT restaurant_id) AS restaurants_visited
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT restaurant_id) > 1
ORDER BY restaurants_visited DESC;

-- 8. Highest Revenue Restaurant in Every Cuisine
-- Concept: Correlated Subquery
SELECT
cuisine,
restaurant_name,
revenue
FROM
(
SELECT
r.restaurant_id,
r.restaurant_name,
r.cuisine,
SUM(o.total_amount) AS revenue
FROM restaurants r
JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY
r.restaurant_id,
r.restaurant_name,
r.cuisine
) revenue_table
WHERE revenue =
(
SELECT MAX(rt.revenue)
FROM
(
SELECT
r2.restaurant_id,
r2.cuisine,
SUM(o2.total_amount) AS revenue
FROM restaurants r2
JOIN orders o2
ON r2.restaurant_id = o2.restaurant_id
GROUP BY
r2.restaurant_id,
r2.cuisine
) rt
WHERE rt.cuisine = revenue_table.cuisine
);

-- 9. Orders Containing More Than Three Different Items
-- Concept: HAVING
SELECT
order_id,
COUNT(DISTINCT item_id) AS unique_items
FROM order_items
GROUP BY order_id
HAVING COUNT(DISTINCT item_id) > 3
ORDER BY unique_items DESC;

-- 10. Customers Who Ordered From the Highest Rated Restaurant
-- Concept: Nested Subquery
SELECT DISTINCT
c.customer_name,
r.restaurant_name,
r.rating
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
JOIN restaurants r
ON o.restaurant_id = r.restaurant_id
WHERE r.restaurant_id =
(
SELECT restaurant_id
FROM restaurants
ORDER BY rating DESC
LIMIT 1
);

-- 11. Menu Items Never Ordered
-- Concept: NOT EXISTS
SELECT
item_id,
item_name,
price
FROM menu_items m
WHERE NOT EXISTS
(
SELECT 1
FROM order_items oi
WHERE oi.item_id = m.item_id
)
ORDER BY price DESC;

-- 12. Rank Restaurants by Average Rating
SELECT
    restaurant_name,
    area,
    rating,
    RANK() OVER (ORDER BY rating DESC) AS restaurant_rank
FROM restaurants;


-- 13. Dense Rank Restaurants Within Each City
SELECT
    area,
    restaurant_name,
    rating,
    DENSE_RANK() OVER(
        PARTITION BY area
        ORDER BY rating DESC
    ) AS city_rank
FROM restaurants;

-- 14. Find Top 3 Restaurants in Every City

WITH RankedRestaurants AS
(
    SELECT
        area,
        restaurant_name,
        rating,
        DENSE_RANK() OVER(
            PARTITION BY area
            ORDER BY rating DESC
        ) AS rnk
    FROM restaurants
)
SELECT *
FROM RankedRestaurants
WHERE rnk <= 3;

-- 15. Running Total of Revenue
SELECT
    order_datetime,
    total_amount,
    SUM(total_amount) OVER(
        ORDER BY order_datetime
    ) AS cumulative_revenue
FROM orders;

-- 16. Moving Average of Revenue (Last 7 Orders)
SELECT
    order_datetime,
    total_amount,

    AVG(total_amount)
    OVER(
        ORDER BY order_datetime
        ROWS BETWEEN 6 PRECEDING
        AND CURRENT ROW
    ) AS moving_avg
FROM orders;

-- 17. Previous Order Revenue Using LAG()
SELECT
    order_id,
    order_datetime,
    total_amount,

    LAG(total_amount)
    OVER(
        ORDER BY order_datetime
    ) AS previous_order_revenue

FROM orders;

-- 18. Next Order Revenue Using LEAD()
SELECT
    order_id,
    total_amount,

    LEAD(total_amount)
    OVER(
        ORDER BY order_datetime
    ) AS next_order_revenue

FROM orders;

-- 19. Revenue Difference Between Current and Previous Order
SELECT
    order_id,
    total_amount,

    total_amount -
    LAG(total_amount)
    OVER(
        ORDER BY order_datetime
    ) AS revenue_difference

FROM orders;

-- 20. CTE – Average Delivery Time Per City
WITH DeliveryStats AS
(
    SELECT
        r.area,
        AVG(o.actual_delivery_minutes) AS avg_delivery

    FROM orders o
    JOIN restaurants r
    ON o.restaurant_id = r.restaurant_id

    GROUP BY r.area
)

SELECT *
FROM DeliveryStats
ORDER BY avg_delivery;

-- 21. CTE – Restaurants Above Overall Average Rating
WITH AvgRating AS
(
    SELECT AVG(rating) AS overall_avg
    FROM restaurants
)

SELECT
    restaurant_name,
    rating
FROM restaurants, AvgRating
WHERE rating > overall_avg;

-- 22. NTILE() – Divide Restaurants into 4 Performance Groups
SELECT
    restaurant_name,
    rating,
    NTILE(4)
    OVER(
        ORDER BY rating DESC
    ) AS performance_group

FROM restaurants;

-- 23. View: Restaurant Performance Summary
CREATE VIEW restaurant_performance AS
SELECT
    r.restaurant_id,
    r.restaurant_name,
    r.area,
    COUNT(o.order_id) AS total_orders,
    ROUND(AVG(o.total_amount),2) AS avg_order_value,
    SUM(o.total_amount) AS total_revenue
FROM restaurants r
LEFT JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY
    r.restaurant_id,
    r.restaurant_name,
    r.area;
    
SELECT *
FROM restaurant_performance
ORDER BY total_revenue DESC;

-- 24. View: Customer Order Summary
CREATE VIEW customer_summary AS
SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name;
    
SELECT *
FROM customer_summary;

-- 25. Procedure: Orders of a Restaurant
DELIMITER $$

CREATE PROCEDURE GetRestaurantOrders(
    IN rest_id INT
)
BEGIN

SELECT
    order_id,
    customer_id,
    total_amount,
    order_datetime
FROM orders
WHERE restaurant_id = rest_id;

END$$

DELIMITER ;
CALL GetRestaurantOrders(10);

-- 26. Procedure: Revenue by City
DELIMITER $$

CREATE PROCEDURE RevenueByCity(
    IN city_name VARCHAR(100)
)
BEGIN

SELECT
    r.area,
    SUM(o.total_amount) AS total_revenue

FROM restaurants r

JOIN orders o
ON r.restaurant_id = o.restaurant_id

WHERE r.area = city_name

GROUP BY r.area;

END$$

DELIMITER ;

CALL RevenueByCity('Andheri');

-- 27. Procedure: Top Customers
DELIMITER $$

CREATE PROCEDURE TopCustomers(
    IN top_n INT
)

BEGIN

SELECT
    c.customer_name,
    SUM(o.total_amount) AS total_spent

FROM customers c

JOIN orders o
ON c.customer_id = o.customer_id

GROUP BY c.customer_name

ORDER BY total_spent DESC

LIMIT top_n;

END$$

DELIMITER ;

CALL TopCustomers(10);
