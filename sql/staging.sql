-- =========================
-- STAGING: VENDAS RAW (REFLETE CSV ORIGINAL)
-- =========================
DROP TABLE IF EXISTS stg_sales_raw;

CREATE TABLE stg_sales_raw (
    customer_reference VARCHAR(100),
    item_purchased VARCHAR(255),
    purchase_amount_usd DECIMAL(10,2),
    purchase_date DATE,
    review_rating DECIMAL(3,1),
    payment_method VARCHAR(50)
);
