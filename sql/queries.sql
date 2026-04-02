-- Total sales by product
SELECT p.product_name, SUM(f.total_price) AS total_sales
FROM fact_sales f
JOIN dim_product p ON f.product_id = p.product_id
GROUP BY p.product_name;

-- Sales by date
SELECT d.order_date, SUM(f.total_price) AS total_sales
FROM fact_sales f
JOIN dim_date d ON f.date_id = d.date_id
GROUP BY d.order_date;

-- Detailed view
SELECT 
    p.product_name,
    d.order_date,
    f.quantity,
    f.total_price
FROM fact_sales f
JOIN dim_product p ON f.product_id = p.product_id
JOIN dim_date d ON f.date_id = d.date_id;