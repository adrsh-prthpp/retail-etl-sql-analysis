--select * from df_orders

--find top 10 highest revenue products
SELECT product_id, SUM(sale_price) AS sales
FROM df_orders
GROUP BY product_id
ORDER BY sales DESC
LIMIT 10;

--top 5 selling products per region
WITH product_sales AS (
    SELECT
        region,
        product_id,
        SUM(sale_price) AS sales,
        RANK() OVER (
            PARTITION BY region
            ORDER BY SUM(sale_price) DESC
        ) AS rnk
    FROM df_orders
    GROUP BY region, product_id
)
SELECT
    region,
    product_id,
    sales,
    rnk
FROM product_sales
WHERE rnk <= 5
ORDER BY region, rnk;

--get month to month growth comparision over 2022 and 2023
WITH monthly_sales AS (
    SELECT
        STRFTIME('%Y', order_date) AS year,
        STRFTIME('%m', order_date) AS month,
        SUM(sale_price) AS sales
    FROM df_orders
    GROUP BY STRFTIME('%Y', order_date), STRFTIME('%m', order_date)
)
SELECT
    month,
    SUM(CASE WHEN year = '2022' THEN sales ELSE 0 END) AS sales_2022,
    SUM(CASE WHEN year = '2023' THEN sales ELSE 0 END) AS sales_2023
FROM monthly_sales
GROUP BY month
ORDER BY month;

--highest category sales in each month
WITH ranked_sales AS (
    SELECT
        STRFTIME('%Y-%m', order_date) AS year_month,
        category,
        SUM(sale_price) AS sales,
        RANK() OVER (
            PARTITION BY STRFTIME('%Y-%m', order_date)
            ORDER BY SUM(sale_price) DESC
        ) AS rnk
    FROM df_orders
    GROUP BY STRFTIME('%Y-%m', order_date), category
)
SELECT
    year_month,
    category,
    sales
FROM ranked_sales
WHERE rnk = 1
ORDER BY year_month;

--most profitable product in each category
WITH product_profit AS (
    SELECT
        category,
        product_id,
        SUM(profit) AS total_profit
    FROM df_orders
    GROUP BY category, product_id
),
ranked_products AS (
    SELECT
        category,
        product_id,
        total_profit,
        RANK() OVER (
            PARTITION BY category
            ORDER BY total_profit DESC
        ) AS rnk
    FROM product_profit
)
SELECT
    category,
    product_id,
    total_profit
FROM ranked_products
WHERE rnk = 1
ORDER BY category;






