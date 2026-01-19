-- =========================
-- RESET PARA REPROCESSAMENTO LIMPO
-- =========================
TRUNCATE TABLE fact_sales;

TRUNCATE TABLE dim_channel RESTART IDENTITY CASCADE;
TRUNCATE TABLE dim_customer RESTART IDENTITY CASCADE;
TRUNCATE TABLE dim_product RESTART IDENTITY CASCADE;
TRUNCATE TABLE dim_date RESTART IDENTITY CASCADE;


-- =========================
-- DIMENSÃO: DATA
-- Transformar data de compra em uma dimensão de tempo com chave analítica
-- =========================
INSERT INTO dim_date (date_id, full_date, year, month, month_name, day)
SELECT DISTINCT
    EXTRACT(YEAR FROM purchase_date)::INT * 10000 +
    EXTRACT(MONTH FROM purchase_date)::INT * 100 +
    EXTRACT(DAY FROM purchase_date)::INT        AS date_id,
    purchase_date                               AS full_date,
    EXTRACT(YEAR FROM purchase_date)::INT       AS year,
    EXTRACT(MONTH FROM purchase_date)::INT      AS month,
    TO_CHAR(purchase_date, 'Month')             AS month_name,
    EXTRACT(DAY FROM purchase_date)::INT        AS day
FROM stg_sales_raw
WHERE purchase_date IS NOT NULL;


-- =========================
-- DIMENSÃO: PRODUTO
-- Definindo categoria padrão para analise sem granularidade
-- =========================
INSERT INTO dim_product (product_name, category)
SELECT DISTINCT
    item_purchased AS product_name,
    'Moda'          AS category
FROM stg_sales_raw;

-- =========================
-- DIMENSÃO: CLIENTE
-- Identificar técnico do cliente
-- =========================
INSERT INTO dim_customer (customer_reference)
SELECT DISTINCT
    customer_reference
FROM stg_sales_raw;

-- =========================
-- DIMENSÃO: CANAL
-- Criando uma dimensão simulada para análise omnichannel
-- =========================
INSERT INTO dim_channel (channel_name)
VALUES ('Loja'), ('Ecommerce');
-- =========================
-- FATO: VENDAS
-- Transformar cada registro bruto em um evento de venda, relacionando tempo, produto, cliente e canal, com regras explícitas
-- =========================
INSERT INTO fact_sales (
    date_id,
    product_id,
    customer_id,
    channel_id,
    quantity,
    revenue,
    cost
)
SELECT
    d.date_id,
    p.product_id,
    c.customer_id,
    CASE
        WHEN MOD(ROW_NUMBER() OVER (), 2) = 0 THEN 1
        ELSE 2
    END                        AS channel_id,
    1                           AS quantity,
    s.purchase_amount_usd       AS revenue,
    s.purchase_amount_usd * 0.6 AS cost
FROM stg_sales_raw s
JOIN dim_date d
    ON d.full_date = s.purchase_date
JOIN dim_product p
    ON p.product_name = s.item_purchased
JOIN dim_customer c
    ON c.customer_reference = s.customer_reference;

