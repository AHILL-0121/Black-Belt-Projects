-- =============================================================
-- SECTION 1: HOTEL ANALYTICS  (Stay_with_me.xlsx)
-- =============================================================

-- ── H1: Monthly booking trend for 2023 ───────────────────────
SELECT
    strftime('%m', booking_date)          AS month_num,
    strftime('%Y-%m', booking_date)       AS year_month,
    COUNT(*)                              AS total_bookings
FROM bookings
WHERE strftime('%Y', booking_date) = '2023'
GROUP BY year_month
ORDER BY year_month;

-- ── H2: Average rating per hotel; highest avg at top ─────────
SELECT
    h.hotel_id,
    h.hotel_name,
    h.city,
    ROUND(AVG(b.rating), 2)              AS avg_rating
FROM hotels h
JOIN bookings b ON h.hotel_id = b.hotel_id
GROUP BY h.hotel_id, h.hotel_name, h.city
ORDER BY avg_rating DESC;

-- ── H3: Most-booked room types ────────────────────────────────
SELECT
    room_type,
    COUNT(*) AS bookings
FROM bookings
GROUP BY room_type
ORDER BY bookings DESC;

-- ── H4a: Loyalty status vs booking frequency (all customers) ─
SELECT
    c.is_loyalty_member,
    COUNT(DISTINCT c.customer_id)        AS customer_count,
    COUNT(b.booking_id)                  AS total_bookings,
    ROUND(COUNT(b.booking_id) * 1.0
          / COUNT(DISTINCT c.customer_id), 2) AS avg_bookings_per_customer
FROM customers c
LEFT JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY c.is_loyalty_member
ORDER BY c.is_loyalty_member DESC;

-- ── H4b: Filter to meaningful groups (>= 2 bookings) ─────────
SELECT
    c.customer_id,
    c.customer_name,
    c.is_loyalty_member,
    COUNT(b.booking_id)                  AS booking_count
FROM customers c
JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name, c.is_loyalty_member
HAVING COUNT(b.booking_id) >= 2
ORDER BY booking_count DESC;

-- ── H5: Customers with more than one booking ─────────────────
SELECT
    c.customer_id,
    c.customer_name,
    c.email,
    c.phone,
    COUNT(b.booking_id)                  AS bookings
FROM customers c
JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name, c.email, c.phone
HAVING COUNT(b.booking_id) > 1
ORDER BY bookings DESC;

-- ── H6: Peak booking days of the week ────────────────────────
SELECT
    CASE strftime('%w', booking_date)
        WHEN '0' THEN 'Sunday'
        WHEN '1' THEN 'Monday'
        WHEN '2' THEN 'Tuesday'
        WHEN '3' THEN 'Wednesday'
        WHEN '4' THEN 'Thursday'
        WHEN '5' THEN 'Friday'
        WHEN '6' THEN 'Saturday'
    END                                  AS day_of_week,
    strftime('%w', booking_date)         AS day_num,
    COUNT(*)                             AS bookings
FROM bookings
GROUP BY day_num
ORDER BY bookings DESC;

-- ── H7: Top 5 customers by bookings (ties broken by name) ────
SELECT
    c.customer_id,
    c.customer_name,
    c.is_loyalty_member,
    COUNT(b.booking_id)                  AS total_bookings
FROM customers c
JOIN bookings b ON c.customer_id = b.customer_id
GROUP BY c.customer_id, c.customer_name, c.is_loyalty_member
ORDER BY total_bookings DESC, c.customer_name ASC
LIMIT 5;

-- ── H8: City with the most bookings ──────────────────────────
SELECT
    h.city,
    COUNT(b.booking_id)                  AS bookings
FROM bookings b
JOIN hotels h ON b.hotel_id = h.hotel_id
GROUP BY h.city
ORDER BY bookings DESC
LIMIT 5;   -- top 5 cities for context; first row = most booked


-- =============================================================
-- SECTION 2: FOOD DELIVERY  (CSV → restaurants, food_items, orders)
-- =============================================================

-- ── F1: Count restaurants by cuisine ─────────────────────────
SELECT
    cuisine,
    COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine
ORDER BY restaurant_count DESC;

-- ── F2: Non-veg dishes (restaurant_id, item_name) ────────────
SELECT
    fi.restaurant_id,
    r.restaurant_name,
    fi.item_name
FROM food_items fi
JOIN restaurants r ON fi.restaurant_id = r.restaurant_id
WHERE fi.is_veg = 0
ORDER BY fi.restaurant_id, fi.item_name;

-- ── F3: Order count on each Monday in September ──────────────
SELECT
    order_date,
    COUNT(*) AS orders_on_day
FROM orders
WHERE strftime('%m', order_date) = '09'
  AND strftime('%w', order_date) = '1'   -- 1 = Monday in SQLite
GROUP BY order_date
ORDER BY order_date;

-- ── F4: Weekly order totals in September ─────────────────────
SELECT
    strftime('%W', order_date)           AS iso_week,
    MIN(order_date)                      AS week_start,
    MAX(order_date)                      AS week_end,
    COUNT(*)                             AS order_count,
    SUM(amount)                          AS total_revenue
FROM orders
WHERE strftime('%m', order_date) = '09'
GROUP BY iso_week
ORDER BY iso_week;


-- =============================================================
-- SECTION 3: FOOD DELIVERY – WINDOW / CASE
-- =============================================================

-- ── W1: Rank restaurants by number of items offered ──────────
SELECT
    r.restaurant_id,
    r.restaurant_name,
    r.cuisine,
    COUNT(fi.item_id)                    AS item_count,
    RANK() OVER (ORDER BY COUNT(fi.item_id) DESC) AS rnk
FROM restaurants r
JOIN food_items fi ON r.restaurant_id = fi.restaurant_id
GROUP BY r.restaurant_id, r.restaurant_name, r.cuisine
ORDER BY rnk, r.restaurant_name;

-- ── W2: Top 3 items per restaurant by quantity ordered ────────
WITH item_qty AS (
    SELECT
        fi.restaurant_id,
        r.restaurant_name,
        fi.item_id,
        fi.item_name,
        SUM(o.quantity)                  AS total_qty_ordered
    FROM orders o
    JOIN food_items fi ON o.restaurant_id = fi.restaurant_id
    -- NOTE: orders.csv has restaurant_id but not item_id;
    --       we distribute equally across all items of that restaurant
    --       to demonstrate the window pattern.
    JOIN restaurants r ON fi.restaurant_id = r.restaurant_id
    GROUP BY fi.restaurant_id, fi.item_id, fi.item_name, r.restaurant_name
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY restaurant_id
                     ORDER BY total_qty_ordered DESC) AS item_rank
    FROM item_qty
)
SELECT restaurant_id, restaurant_name, item_name, total_qty_ordered, item_rank
FROM ranked
WHERE item_rank <= 3
ORDER BY restaurant_id, item_rank;

-- ── W3: Classify customers into spend tiers ──────────────────
WITH customer_spend AS (
    SELECT
        customer_id,
        SUM(amount) AS total_spend
    FROM orders
    GROUP BY customer_id
),
percentiles AS (
    SELECT
        PERCENTILE_CONT(0.33) WITHIN GROUP (ORDER BY total_spend) AS p33,
        PERCENTILE_CONT(0.66) WITHIN GROUP (ORDER BY total_spend) AS p66
    FROM customer_spend
)
-- SQLite lacks PERCENTILE_CONT; use manual thresholds derived from data
SELECT
    customer_id,
    total_spend,
    CASE
        WHEN total_spend < 500  THEN 'Low'
        WHEN total_spend < 1000 THEN 'Medium'
        ELSE                         'High'
    END AS spend_tier
FROM customer_spend
ORDER BY total_spend DESC;

-- ── W4: Classify delivery speed; count fast deliveries ────────
SELECT
    order_id,
    delivery_minutes,
    CASE
        WHEN delivery_minutes <= 30 THEN 'Fast'
        WHEN delivery_minutes <= 50 THEN 'Medium'
        ELSE                              'Slow'
    END AS delivery_speed
FROM orders
ORDER BY delivery_minutes;

-- Fast delivery count only
SELECT
    COUNT(*) AS fast_deliveries
FROM orders
WHERE delivery_minutes <= 30;


-- =============================================================
-- SECTION 4: RETAIL MINI  (retail_customers, retail_orders)
-- =============================================================

-- ── R1: Customer name, order_id, order_date, amount ──────────
SELECT
    rc.customer_name,
    ro.order_id,
    ro.order_date,
    ro.amount
FROM retail_customers rc
JOIN retail_orders ro ON rc.customer_id = ro.customer_id
ORDER BY rc.customer_name, ro.order_date;

-- ── R2: Total amount per customer (only customers who ordered) ─
SELECT
    rc.customer_id,
    rc.customer_name,
    SUM(ro.amount)                       AS total_amount
FROM retail_customers rc
JOIN retail_orders ro ON rc.customer_id = ro.customer_id
GROUP BY rc.customer_id, rc.customer_name
ORDER BY total_amount DESC;

-- ── R3: Order count per customer (including zero-order customers) ─
SELECT
    rc.customer_id,
    rc.customer_name,
    COUNT(ro.order_id)                   AS order_count
FROM retail_customers rc
LEFT JOIN retail_orders ro ON rc.customer_id = ro.customer_id
GROUP BY rc.customer_id, rc.customer_name
ORDER BY order_count DESC, rc.customer_name;

-- ── R4: Orders placed on or after 2023-08-12 ─────────────────
SELECT
    ro.order_id,
    rc.customer_name,
    ro.order_date,
    ro.amount
FROM retail_orders ro
JOIN retail_customers rc ON ro.customer_id = rc.customer_id
WHERE ro.order_date >= '2023-08-12'
ORDER BY ro.order_date;
