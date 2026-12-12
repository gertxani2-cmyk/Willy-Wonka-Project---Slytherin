SELECT c.state_province, -- sales by state
       COUNT(o.id_order) AS nborder,
       SUM(o.order_unit * p.unit_price) AS sales,
       SUM(CASE WHEN YEAR(o.order_date) = 2021 THEN o.order_unit * p.unit_price END) AS sales_2021,
       SUM(CASE WHEN YEAR(o.order_date) = 2022 THEN o.order_unit * p.unit_price END) AS sales_2022,
       SUM(CASE WHEN YEAR(o.order_date) = 2023 THEN o.order_unit * p.unit_price END) AS sales_2023,
       SUM(CASE WHEN YEAR(o.order_date) = 2024 THEN o.order_unit * p.unit_price END) AS sales_2024,
       SUM(CASE WHEN YEAR(o.order_date) = 2024 THEN o.order_unit * p.unit_price END)
         - SUM(CASE WHEN YEAR(o.order_date) = 2023 THEN o.order_unit * p.unit_price END) AS evol_2024_vs_2023
FROM ordering o
JOIN customer c ON c.customer_id = o.customer_id
JOIN products p ON p.product_id = o.product_id
GROUP BY c.state_province
ORDER BY sales DESC;


SELECT p.product_name, -- gross profit
		p.unit_price,
       p.unit_gross_profit,
       p.unit_gross_profit/p.unit_price AS margin,
       SUM(o.order_unit) AS units_sales,
       SUM(o.order_unit * p.unit_gross_profit) AS total_profit,
       CASE
           WHEN p.unit_gross_profit / p.unit_price >= 0.60 THEN 'high margin'
           WHEN p.unit_gross_profit / p.unit_price >= 0.45 THEN 'medium margin'
           ELSE 'low margin'
       END AS margin_category
FROM products p
LEFT JOIN ordering o ON o.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.unit_gross_profit, p.unit_price
ORDER BY total_profit DESC;

SELECT f.factory, -- volume per unit
       COUNT(o.id_order) AS nb_order,
       SUM(CASE WHEN YEAR(o.order_date) = 2021 THEN o.order_unit END) AS units_2021,
       SUM(CASE WHEN YEAR(o.order_date) = 2022 THEN o.order_unit END) AS units_2022,
       SUM(CASE WHEN YEAR(o.order_date) = 2023 THEN o.order_unit END) AS units_2023,
       SUM(CASE WHEN YEAR(o.order_date) = 2024 THEN o.order_unit END) AS units_2024,
       SUM(o.order_unit) AS total
FROM factory f
JOIN products p ON p.factory_id = f.factory_id
LEFT JOIN ordering o ON o.product_id = p.product_id
GROUP BY f.factory_id, f.factory
ORDER BY total DESC;

SELECT c.customer_id, c.city, c.country_region, -- Top 10 client
       COUNT(o.id_order) AS nb_order,
       SUM(o.order_unit * p.unit_price) AS total_expense
FROM customer c
JOIN ordering o ON o.customer_id = c.customer_id
JOIN products p ON p.product_id = o.product_id
GROUP BY c.customer_id, c.city, c.country_region
ORDER BY total_expense DESC
LIMIT 10;

SELECT YEAR(o.order_date) AS year, -- sales M/Y
       MONTHNAME(o.order_date) AS month,
       MONTH(o.order_date) AS month_nb,
       SUM(o.order_unit * p.unit_price) AS mensal_sales,
       AVG(o.order_unit) AS nb_unit_per_order
FROM ordering o
JOIN products p ON p.product_id = o.product_id
GROUP BY year, month_nb, month
ORDER BY year, month_nb;

--------------------------------------------------------- 
-- focus on valentine's day
-----------------------------------------------------------  

SELECT p.product_name, p.division, -- top products in february
       COUNT(o.id_order) AS order_nb,
       SUM(o.order_unit) AS units_sold,
       SUM(o.order_unit * p.unit_price) AS feb_sales,
       SUM(o.order_unit * p.unit_gross_profit) AS feb_profit
FROM ordering o
JOIN products p ON p.product_id = o.product_id
WHERE MONTH(o.order_date) = 2
GROUP BY p.product_id, p.product_name, p.division
ORDER BY feb_sales DESC;

SELECT p.product_name, -- isolating valentine's day
       SUM(CASE WHEN DAY(o.order_date) BETWEEN 5 AND 14 THEN o.order_unit ELSE 0 END) AS units_valentine,
       SUM(CASE WHEN DAY(o.order_date) NOT BETWEEN 5 AND 14 THEN o.order_unit ELSE 0 END) AS units_rest_feb,
       ROUND(100 * SUM(CASE WHEN DAY(o.order_date) BETWEEN 5 AND 14 THEN o.order_unit ELSE 0 END)
             / NULLIF(SUM(o.order_unit), 0), 1) AS percent_valentine
FROM ordering o
JOIN products p ON p.product_id = o.product_id
WHERE MONTH(o.order_date) = 2
GROUP BY p.product_id, p.product_name
ORDER BY units_valentine DESC;

