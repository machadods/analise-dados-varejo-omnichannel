-- Receita total
SELECT SUM(revenue) AS total_revenue
FROM fact_sales;

-- Receita por canal
SELECT
    ch.channel_name,
    SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_channel ch ON ch.channel_id = f.channel_id
GROUP BY ch.channel_name;

-- Ticket médio
SELECT
    SUM(revenue) / COUNT(*) AS avg_ticket
FROM fact_sales;

-- Margem bruta
SELECT
    (SUM(revenue) - SUM(cost)) AS gross_margin,
    (SUM(revenue) - SUM(cost)) / SUM(revenue) * 100 AS margin_pct
FROM fact_sales;

-- Evolução mensal
SELECT
    d.year,
    d.month,
    SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_date d ON d.date_id = f.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month;

-- Top 10 produtos
SELECT
    p.product_name,
    SUM(f.revenue) AS revenue
FROM fact_sales f
JOIN dim_product p ON p.product_id = f.product_id
GROUP BY p.product_name
ORDER BY revenue DESC
LIMIT 10;
