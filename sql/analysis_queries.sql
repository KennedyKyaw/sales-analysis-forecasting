-- Setup: create the sales view from the cleaned CSV
CREATE VIEW sales AS
SELECT * FROM read_csv_auto('data/sales_clean.csv');

--Query 1: Monthly revenue
SELECT strftime(order_date, '%Y-%m') AS month,
           ROUND(SUM(sales), 2) AS revenue
FROM sales
GROUP BY month
ORDER BY month

--Query 2: Yearly revenue and profit
SELECT year(order_date) AS year,
        ROUND(SUM(sales), 2) AS revenue,
        ROUND(SUM(profit), 2) AS profit
FROM sales
GROUP BY year
ORDER BY year

--Query 3: Top 10 products by sales
SELECT product_name,
        ROUND(SUM(sales), 2) AS revenue
FROM sales
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10

--Query 4: Sales and profit by category
SELECT category,
        ROUND(SUM(sales), 2) AS revenue,
        ROUND(SUM(profit), 2) AS profit,
        ROUND(SUM(profit) / SUM(sales) * 100, 1) AS profit_margin_pct
FROM sales
GROUP BY category
ORDER BY revenue DESC

--Query 5: Sales and profit by region
SELECT region,
        ROUND(SUM(sales), 2) AS revenue,
        ROUND(SUM(profit), 2) AS profit
FROM sales
GROUP BY region
ORDER BY revenue DESC

--Query 6: Top 10 customers
SELECT customer_name,
        COUNT(DISTINCT order_id) AS orders,
        ROUND(SUM(sales), 2) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10

--Query 7: Month-over-month growth (window function)
WITH monthly AS (
    SELECT strftime(order_date, '%Y-%m') AS month,
            SUM(sales) AS revenue
    FROM sales
    GROUP BY month
)
SELECT month,
        ROUND(revenue, 2) AS revenue,
        ROUND(LAG(revenue) OVER (ORDER BY month), 2) AS prev_month,
        ROUND((revenue - LAG(revenue) OVER (ORDER BY month))
                / LAG(revenue) OVER (ORDER BY month) * 100, 1) AS growth_pct
FROM monthly
ORDER BY month

--Query 8: Loss-making sub-categories
SELECT sub_category,
        ROUND(SUM(profit), 2) AS profit
FROM sales
GROUP BY sub_category
HAVING SUM(profit) < 0
ORDER BY profit

