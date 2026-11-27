-- SQLite schema for the clean transaction file.
PRAGMA foreign_keys = ON;

DROP VIEW IF EXISTS sales_detail;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id TEXT PRIMARY KEY NOT NULL
) STRICT;

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    brand TEXT NOT NULL,
    category TEXT NOT NULL,
    product TEXT NOT NULL,
    UNIQUE (brand, category, product)
) STRICT;

CREATE TABLE transactions (
    transaction_id TEXT PRIMARY KEY NOT NULL,
    purchase_date TEXT NOT NULL CHECK (date(purchase_date) IS NOT NULL AND date(purchase_date) = purchase_date),
    customer_id TEXT NOT NULL REFERENCES customers(customer_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    city TEXT NOT NULL,
    sales_channel TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_cop INTEGER NOT NULL CHECK (unit_price_cop > 0),
    unit_cost_cop INTEGER NOT NULL CHECK (unit_cost_cop > 0),
    discount_pct INTEGER NOT NULL CHECK (discount_pct BETWEEN 0 AND 100),
    payment_method TEXT NOT NULL,
    CHECK ((quantity * unit_price_cop * discount_pct) % 100 = 0)
) STRICT;

-- The view keeps the financial formulas in one place.
CREATE VIEW sales_detail AS
WITH amounts AS (
    SELECT t.*, p.brand, p.category, p.product,
           t.quantity * t.unit_price_cop AS gross_sales_cop,
           t.quantity * t.unit_price_cop * t.discount_pct / 100 AS discount_amount_cop,
           t.quantity * t.unit_cost_cop AS cogs_cop
    FROM transactions AS t
    INNER JOIN products AS p ON p.product_id = t.product_id
)
SELECT *,
       gross_sales_cop - discount_amount_cop AS net_revenue_cop,
       gross_sales_cop - discount_amount_cop - cogs_cop AS gross_profit_cop
FROM amounts;
