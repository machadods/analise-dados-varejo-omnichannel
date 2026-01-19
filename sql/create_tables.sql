-- =========================
-- DIMENSÃO: DATA
-- =========================
CREATE TABLE dim_date (
    date_id INT PRIMARY KEY,
    full_date DATE NOT NULL,
    year INT NOT NULL,
    month INT NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    day INT NOT NULL
);

-- =========================
-- DIMENSÃO: PRODUTO
-- =========================
CREATE TABLE dim_product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL
);

-- =========================
-- DIMENSÃO: CLIENTE
-- =========================
CREATE TABLE dim_customer (
    customer_id SERIAL PRIMARY KEY,
    customer_reference VARCHAR(100)
);

-- =========================
-- DIMENSÃO: CANAL
-- =========================
CREATE TABLE dim_channel (
    channel_id SERIAL PRIMARY KEY,
    channel_name VARCHAR(50) NOT NULL
);

-- =========================
-- FATO: VENDAS
-- =========================
CREATE TABLE fact_sales (
    sales_id SERIAL PRIMARY KEY,
    date_id INT NOT NULL,
    product_id INT NOT NULL,
    customer_id INT NOT NULL,
    channel_id INT NOT NULL,
    quantity INT NOT NULL,
    revenue DECIMAL(10,2) NOT NULL,
    cost DECIMAL(10,2),

    CONSTRAINT fk_date FOREIGN KEY (date_id) REFERENCES dim_date(date_id),
    CONSTRAINT fk_product FOREIGN KEY (product_id) REFERENCES dim_product(product_id),
    CONSTRAINT fk_customer FOREIGN KEY (customer_id) REFERENCES dim_customer(customer_id),
    CONSTRAINT fk_channel FOREIGN KEY (channel_id) REFERENCES dim_channel(channel_id)
);
