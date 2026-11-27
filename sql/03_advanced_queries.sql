-- Query 10 | Which products exceeded the average net revenue per product?
WITH product_totals AS (
    SELECT product_id, brand, product, SUM(net_revenue_cop) AS net_revenue_cop
    FROM sales_detail
    GROUP BY product_id, brand, product
)
SELECT brand, product, net_revenue_cop
FROM product_totals
WHERE net_revenue_cop > (SELECT AVG(net_revenue_cop) FROM product_totals)
ORDER BY net_revenue_cop DESC, product;

-- Query 11 | How does gross margin vary by discount band?
WITH discount_bands AS (
    SELECT *,
           CASE WHEN discount_pct = 0 THEN 0
                WHEN discount_pct <= 10 THEN 1
                WHEN discount_pct <= 20 THEN 2
                ELSE 3 END AS band_order
    FROM sales_detail
)
SELECT CASE band_order WHEN 0 THEN '0%' WHEN 1 THEN '1–10%'
           WHEN 2 THEN '11–20%' ELSE '21–100%' END AS discount_band,
       COUNT(*) AS transactions, SUM(net_revenue_cop) AS net_revenue_cop,
       SUM(gross_profit_cop) AS gross_profit_cop,
       1.0 * SUM(gross_profit_cop) / NULLIF(SUM(net_revenue_cop), 0) AS gross_margin
FROM discount_bands
GROUP BY band_order
ORDER BY band_order;

-- Query 12 | How many observed customers bought more than once?
WITH customer_activity AS (
    SELECT c.customer_id, COUNT(t.transaction_id) AS purchases
    FROM customers AS c
    LEFT JOIN transactions AS t ON t.customer_id = c.customer_id
    GROUP BY c.customer_id
)
SELECT COUNT(*) AS customers,
       SUM(CASE WHEN purchases >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
       AVG(CASE WHEN purchases >= 2 THEN 1.0 ELSE 0.0 END) AS repeat_customer_rate
FROM customer_activity
WHERE purchases > 0;

-- Query 13 | How are customers distributed by purchase frequency?
WITH customer_activity AS (
    SELECT customer_id, COUNT(*) AS purchases
    FROM transactions
    GROUP BY customer_id
), segments AS (
    SELECT CASE WHEN purchases = 1 THEN 1 WHEN purchases <= 4 THEN 2 ELSE 3 END AS segment_order
    FROM customer_activity
)
SELECT CASE segment_order WHEN 1 THEN '1 purchase' WHEN 2 THEN '2–4 purchases'
           ELSE '5+ purchases' END AS segment,
       COUNT(*) AS customers
FROM segments
GROUP BY segment_order
ORDER BY segment_order;

-- Query 14 | How did net revenue change from last month and the same month last year?
WITH monthly AS (
    SELECT substr(purchase_date, 1, 7) AS month, SUM(net_revenue_cop) AS net_revenue_cop
    FROM sales_detail
    GROUP BY month
), comparisons AS (
    SELECT *, LAG(net_revenue_cop) OVER (ORDER BY month) AS previous_month,
           LAG(net_revenue_cop, 12) OVER (ORDER BY month) AS previous_year
    FROM monthly
)
SELECT month, net_revenue_cop,
       1.0 * net_revenue_cop / NULLIF(previous_month, 0) - 1 AS mom_revenue_growth,
       1.0 * net_revenue_cop / NULLIF(previous_year, 0) - 1 AS yoy_revenue_growth
FROM comparisons
ORDER BY month;

-- Query 15 | Which products rank first by gross profit within each category?
WITH product_totals AS (
    SELECT product_id, category, product, SUM(gross_profit_cop) AS gross_profit_cop
    FROM sales_detail
    GROUP BY product_id, category, product
), ranked AS (
    SELECT *, RANK() OVER (PARTITION BY category ORDER BY gross_profit_cop DESC) AS profit_rank
    FROM product_totals
)
SELECT category, product, gross_profit_cop, profit_rank
FROM ranked
WHERE profit_rank = 1
ORDER BY category, product;

-- Query 16 | Which product did each of the ten highest-spending customers buy first?
WITH customer_spend AS (
    SELECT customer_id, SUM(net_revenue_cop) AS customer_revenue_cop
    FROM sales_detail
    GROUP BY customer_id
    ORDER BY customer_revenue_cop DESC, customer_id
    LIMIT 10
), ordered_purchases AS (
    SELECT s.customer_id, s.purchase_date, s.product, c.customer_revenue_cop,
           ROW_NUMBER() OVER (PARTITION BY s.customer_id ORDER BY s.purchase_date, s.transaction_id) AS purchase_order
    FROM sales_detail AS s
    INNER JOIN customer_spend AS c ON c.customer_id = s.customer_id
)
SELECT customer_id, purchase_date AS first_purchase_date, product, customer_revenue_cop
FROM ordered_purchases
WHERE purchase_order = 1
ORDER BY customer_revenue_cop DESC, customer_id;

-- Query 17 | How did total annual revenue change across full calendar years?
WITH annual AS (
    SELECT substr(purchase_date, 1, 4) AS year, SUM(net_revenue_cop) AS net_revenue_cop,
           COUNT(DISTINCT substr(purchase_date, 1, 7)) AS months
    FROM sales_detail
    GROUP BY year
)
SELECT year, net_revenue_cop, months,
       1.0 * net_revenue_cop / NULLIF(LAG(net_revenue_cop) OVER (ORDER BY year), 0) - 1 AS yoy_revenue_growth
FROM annual
WHERE months = 12
ORDER BY year;
