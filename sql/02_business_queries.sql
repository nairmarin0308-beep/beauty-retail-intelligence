-- Query 01 | Which transactions were recorded most recently?
SELECT transaction_id, purchase_date, city, sales_channel, net_revenue_cop
FROM sales_detail
ORDER BY purchase_date DESC, transaction_id DESC
LIMIT 10;

-- Query 02 | What were the largest online orders with a discount of at least 20%?
SELECT transaction_id, purchase_date, product, discount_pct, net_revenue_cop
FROM sales_detail
WHERE sales_channel = 'En línea' AND discount_pct >= 20
ORDER BY net_revenue_cop DESC, transaction_id
LIMIT 10;

-- Query 03 | What are the overall financial and activity KPIs?
SELECT COUNT(*) AS transactions, COUNT(DISTINCT customer_id) AS unique_customers,
       SUM(quantity) AS total_units,
       SUM(gross_sales_cop) AS gross_sales_cop,
       SUM(discount_amount_cop) AS discount_amount_cop,
       SUM(net_revenue_cop) AS net_revenue_cop,
       SUM(cogs_cop) AS cogs_cop,
       SUM(gross_profit_cop) AS gross_profit_cop,
       1.0 * SUM(gross_profit_cop) / NULLIF(SUM(net_revenue_cop), 0) AS gross_margin,
       AVG(net_revenue_cop) AS average_transaction_value_cop
FROM sales_detail;

-- Query 04 | Which cities account for the most net revenue?
SELECT city, COUNT(*) AS transactions, SUM(net_revenue_cop) AS net_revenue_cop
FROM sales_detail
GROUP BY city
ORDER BY net_revenue_cop DESC, city;

-- Query 05 | How do channels compare in revenue, margin, and promotional activity?
SELECT sales_channel, COUNT(*) AS transactions,
       SUM(net_revenue_cop) AS net_revenue_cop,
       SUM(gross_profit_cop) AS gross_profit_cop,
       1.0 * SUM(gross_profit_cop) / NULLIF(SUM(net_revenue_cop), 0) AS gross_margin,
       AVG(net_revenue_cop) AS average_transaction_value_cop,
       AVG(CASE WHEN discount_pct > 0 THEN 1.0 ELSE 0.0 END) AS discount_transaction_share
FROM sales_detail
GROUP BY sales_channel
ORDER BY net_revenue_cop DESC;

-- Query 06 | Which payment methods are most common in each channel?
SELECT sales_channel, payment_method, COUNT(*) AS transactions
FROM transactions
GROUP BY sales_channel, payment_method
ORDER BY sales_channel, transactions DESC, payment_method;

-- Query 07 | Which brands lead in net revenue and gross margin?
SELECT brand, SUM(net_revenue_cop) AS net_revenue_cop,
       SUM(gross_profit_cop) AS gross_profit_cop,
       1.0 * SUM(gross_profit_cop) / NULLIF(SUM(net_revenue_cop), 0) AS gross_margin
FROM sales_detail
GROUP BY brand
ORDER BY net_revenue_cop DESC;

-- Query 08 | Which categories contribute the most revenue and gross profit?
SELECT category, SUM(quantity) AS units, SUM(net_revenue_cop) AS net_revenue_cop,
       SUM(gross_profit_cop) AS gross_profit_cop,
       1.0 * SUM(gross_profit_cop) / NULLIF(SUM(net_revenue_cop), 0) AS gross_margin
FROM sales_detail
GROUP BY category
ORDER BY net_revenue_cop DESC;

-- Query 09 | Which products sold at least 1,000 units?
SELECT p.brand, p.product, SUM(t.quantity) AS units
FROM transactions AS t
INNER JOIN products AS p ON p.product_id = t.product_id
GROUP BY p.product_id, p.brand, p.product
HAVING SUM(t.quantity) >= 1000
ORDER BY units DESC, p.product;
