-- 1. Overall Sales Performance

SELECT
    COUNT(DISTINCT o.order_id) AS total_delivered_orders,
    ROUND(SUM(oi.price), 2) AS total_gmv,
    ROUND(SUM(oi.freight_value), 2) AS total_freight_value,
    ROUND(SUM(oi.price) / COUNT(DISTINCT o.order_id), 2)
        AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';


-- 2. Monthly Sales Trend

SELECT
    DATE_FORMAT(
        STR_TO_DATE(o.order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m'
    ) AS order_month,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(oi.price), 2) AS monthly_gmv,

    ROUND(SUM(oi.freight_value), 2) AS freight_revenue

FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'delivered'

GROUP BY order_month
ORDER BY order_month;



-- 3. Top Product Categories


-- 3. Top Product Categories by GMV

SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS category,

    COUNT(DISTINCT oi.order_id) AS total_orders,

    COUNT(*) AS total_items,

    ROUND(SUM(oi.price), 2) AS category_gmv

FROM order_items oi

JOIN orders o
    ON oi.order_id = o.order_id

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN category_translation t
    ON p.product_category_name = t.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY category

ORDER BY category_gmv DESC

LIMIT 10;


-- 4. Payment Method Analysis

SELECT
    op.payment_type,

    COUNT(DISTINCT op.order_id) AS total_orders,

    ROUND(SUM(op.payment_value), 2) AS total_payment_value,

    ROUND(AVG(op.payment_value), 2) AS average_payment_value

FROM order_payments op

JOIN orders o
    ON op.order_id = o.order_id

WHERE o.order_status = 'delivered'

GROUP BY op.payment_type

ORDER BY total_payment_value DESC;

-- 5. Geographic Sales Analysis

SELECT
    c.customer_state,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(SUM(oi.price), 2) AS total_gmv

FROM orders o

JOIN customers c
    ON o.customer_id = c.customer_id

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'delivered'

GROUP BY c.customer_state

ORDER BY total_gmv DESC;


-- 6. Delivery Performance

SELECT
    COUNT(*) AS delivered_orders,

    ROUND(
        AVG(
            DATEDIFF(
                STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
                STR_TO_DATE(order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
            )
        ), 2
    ) AS average_delivery_days,

    SUM(
        CASE
            WHEN STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
                 <= STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
            THEN 1 ELSE 0
        END
    ) AS on_time_orders,

    ROUND(
        100.0 * SUM(
            CASE
                WHEN STR_TO_DATE(order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
                     <= STR_TO_DATE(order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
                THEN 1 ELSE 0
            END
        ) / COUNT(*), 2
    ) AS on_time_delivery_percentage

FROM orders

WHERE order_status = 'delivered'
  AND order_delivered_customer_date != ''
  AND order_estimated_delivery_date != '';


  -- 7. Repeat Customer Analysis

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders

    FROM customers c

    JOIN orders o
        ON c.customer_id = o.customer_id

    WHERE o.order_status = 'delivered'

    GROUP BY c.customer_unique_id
)

SELECT
    COUNT(*) AS unique_customers,

    SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        AS repeat_customers,

    SUM(CASE WHEN total_orders = 1 THEN 1 ELSE 0 END)
        AS one_time_customers,

    ROUND(
        100.0 * SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS repeat_customer_percentage

FROM customer_orders;


-- 8. Customer Review Analysis

SELECT
    review_score,

    COUNT(*) AS total_reviews,

    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM order_reviews),
        2
    ) AS percentage_of_reviews

FROM order_reviews

WHERE review_score != ''

GROUP BY review_score

ORDER BY review_score DESC;



-- =====================================================
-- STEP 9.14: ADVANCED SQL BUSINESS ANALYSIS
-- =====================================================


-- 9. Monthly GMV Growth (Calendar Month-over-Month)

WITH RECURSIVE calendar_months AS (
    SELECT DATE('2016-09-01') AS month_start

    UNION ALL

    SELECT DATE_ADD(month_start, INTERVAL 1 MONTH)
    FROM calendar_months
    WHERE month_start < '2018-08-01'
),

monthly_gmv AS (
    SELECT
        DATE_FORMAT(
            STR_TO_DATE(o.order_purchase_timestamp, '%Y-%m-%d %H:%i:%s'),
            '%Y-%m-01'
        ) AS month_start,
        SUM(oi.price) AS monthly_gmv
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY month_start
),

complete_monthly_gmv AS (
    SELECT
        c.month_start,
        COALESCE(m.monthly_gmv, 0) AS monthly_gmv
    FROM calendar_months c
    LEFT JOIN monthly_gmv m
        ON DATE_FORMAT(c.month_start, '%Y-%m-01') = m.month_start
),

growth AS (
    SELECT
        month_start,
        monthly_gmv,
        LAG(monthly_gmv) OVER (ORDER BY month_start) AS previous_month_gmv
    FROM complete_monthly_gmv
)

SELECT
    DATE_FORMAT(month_start, '%Y-%m') AS month,
    ROUND(monthly_gmv, 2) AS monthly_gmv,
    ROUND(
        (monthly_gmv - previous_month_gmv)
        / NULLIF(previous_month_gmv, 0) * 100,
        2
    ) AS mom_growth_percentage
FROM growth
ORDER BY month_start;

-- 10. Order Cancellation Rate

SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'canceled' THEN 1 ELSE 0 END)
        AS canceled_orders,
    ROUND(
        SUM(CASE WHEN order_status = 'canceled' THEN 1 ELSE 0 END)
        / COUNT(*) * 100,
        2
    ) AS cancellation_rate_percentage
FROM orders;


-- 11. Delivery Delays by Customer State

SELECT
    c.customer_state,
    COUNT(*) AS delivered_orders,
    ROUND(
        AVG(
            DATEDIFF(
                STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
                STR_TO_DATE(o.order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
            )
        ),
        2
    ) AS average_delay_days,
    SUM(
        CASE
            WHEN STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
               > STR_TO_DATE(o.order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
            THEN 1 ELSE 0
        END
    ) AS delayed_orders,
    ROUND(
        SUM(
            CASE
                WHEN STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
                   > STR_TO_DATE(o.order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
                THEN 1 ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS delayed_orders_percentage
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date <> ''
  AND o.order_estimated_delivery_date <> ''
GROUP BY c.customer_state
ORDER BY average_delay_days DESC;


-- 12. Review Scores vs Delivery Performance

SELECT
    r.review_score,
    COUNT(*) AS reviewed_orders,
    ROUND(
        AVG(
            DATEDIFF(
                STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s'),
                STR_TO_DATE(o.order_purchase_timestamp, '%Y-%m-%d %H:%i:%s')
            )
        ),
        2
    ) AS average_delivery_days,
    ROUND(
        SUM(
            CASE
                WHEN STR_TO_DATE(o.order_delivered_customer_date, '%Y-%m-%d %H:%i:%s')
                   > STR_TO_DATE(o.order_estimated_delivery_date, '%Y-%m-%d %H:%i:%s')
                THEN 1 ELSE 0
            END
        ) / COUNT(*) * 100,
        2
    ) AS delayed_orders_percentage
FROM order_reviews r
JOIN orders o
    ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date <> ''
  AND o.order_estimated_delivery_date <> ''
GROUP BY r.review_score
ORDER BY r.review_score DESC;


-- 13. Top 10 Sellers by GMV

SELECT
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS total_items_sold,
    ROUND(SUM(oi.price), 2) AS total_gmv,
    ROUND(AVG(oi.price), 2) AS average_item_price
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY oi.seller_id
ORDER BY total_gmv DESC
LIMIT 10;
