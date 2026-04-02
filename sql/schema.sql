-- Create tables
CREATE TABLE dim_product (
    product_id SERIAL PRIMARY KEY,
    product_name TEXT
);

CREATE TABLE dim_date (
    date_id SERIAL PRIMARY KEY,
    order_date DATE
);

CREATE TABLE fact_sales (
    sale_id SERIAL PRIMARY KEY,
    product_id INT,
    date_id INT,
    quantity INT,
    total_price FLOAT
);

-- Insert data
INSERT INTO dim_product (product_name)
VALUES ('Laptop'), ('Phone'), ('Tablet');

INSERT INTO dim_date (order_date)
VALUES ('2024-01-01'), ('2024-01-02'), ('2024-01-03');

INSERT INTO fact_sales (product_id, date_id, quantity, total_price)
VALUES
(1, 1, 1, 50000),
(2, 2, 2, 20000),
(1, 3, 1, 50000);