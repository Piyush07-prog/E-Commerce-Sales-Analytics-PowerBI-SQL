use ecommerce;
RENAME TABLE `ecommerce_data` TO `orders`;

-- 14.	Identify the top 5 most valuable customers using a composite score that combines three key metrics: (SQL)
with customer_stats as (
    select
        customerid,
        sum(coalesce(`sale price`,0) * coalesce(`order quantity`,0)) as total_revenue,
        count(distinct orderid) as order_frequency,
        case 
            when count(distinct orderid) = 0 then 0
            else sum(coalesce(`sale price`,0) * coalesce(`order quantity`,0)) / count(distinct orderid)
        end as avg_order_value
    from orders
    where status <> 'cancelled'
    group by customerid
)
select
    customerid,
    round(total_revenue, 2) as total_revenue,
    order_frequency,
    round(avg_order_value, 2) as avg_order_value,
    round(0.50 * total_revenue + 0.30 * order_frequency + 0.20 * avg_order_value, 2) as composite_score
from customer_stats
order by composite_score desc
limit 5;



-- 15. Calculate the month-over-month growth rate in total revenue across the entire dataset. (SQL)
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(STR_TO_DATE(OrderDate, '%d %M %Y'), '%Y-%m') AS month,
        SUM(`Sale Price`) AS total_revenue
    FROM orders
    GROUP BY DATE_FORMAT(STR_TO_DATE(OrderDate, '%d %M %Y'), '%Y-%m')
),
mom_growth AS (
    SELECT
        month,
        total_revenue,
        LAG(total_revenue) OVER (ORDER BY month) AS prev_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    total_revenue,
    prev_month_revenue,
    ROUND(((total_revenue - prev_month_revenue) / prev_month_revenue) * 100, 2) AS mom_growth_percentage
FROM mom_growth;



-- 16.Calculate the rolling 3-month average revenue for each product category. 

WITH monthly_category_revenue AS (
    SELECT
        `Product Category`,
        DATE_FORMAT(STR_TO_DATE(OrderDate, '%d %M %Y'), '%Y-%m') AS month,
        SUM(`Sale Price`) AS monthly_revenue
    FROM orders
    GROUP BY 
        `Product Category`,
        DATE_FORMAT(STR_TO_DATE(OrderDate, '%d %M %Y'), '%Y-%m')
)
SELECT
    `Product Category`,
    month,
    monthly_revenue,
    ROUND(
        AVG(monthly_revenue) OVER (
            PARTITION BY `Product Category`
            ORDER BY month
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS rolling_3_month_avg_revenue
FROM monthly_category_revenue
ORDER BY `Product Category`, month;


UPDATE orders o
JOIN (
    SELECT CustomerID
    FROM orders
    GROUP BY CustomerID
    HAVING COUNT(OrderID) >= 10
) c ON o.CustomerID = c.CustomerID
SET o.`Sale Price` = CAST(o.`Sale Price` AS DECIMAL(10,2)) * 0.85;



-- 18. Calculate the average number of days between consecutive orders for customers who have placed at least five orders. (SQL)
WITH customer_orders AS (
    SELECT 
        CustomerID, 
        OrderID, 
        OrderDate,
        LEAD(OrderDate) OVER (PARTITION BY CustomerID ORDER BY OrderDate) AS NextOrderDate
    FROM orders
)
SELECT 
    CustomerID,
    AVG(DATEDIFF(NextOrderDate, OrderDate)) AS AverageDaysBetweenOrders,
    COUNT(OrderID) AS OrderCount
FROM customer_orders
GROUP BY CustomerID
HAVING COUNT(OrderID) >= 5;



-- 19. Identify customers who have generated revenue that is more than 30% higher than the average revenue per customer. (SQL)

WITH customer_revenue AS (
    SELECT
        CustomerID,
        SUM(`Sale Price`) AS total_revenue
    FROM orders
    GROUP BY CustomerID
),
avg_revenue AS (
    SELECT
        AVG(total_revenue) AS avg_customer_revenue
    FROM customer_revenue
)
SELECT
    c.CustomerID,
    c.total_revenue
FROM customer_revenue c
CROSS JOIN avg_revenue a
WHERE c.total_revenue > a.avg_customer_revenue * 1.30
ORDER BY c.total_revenue DESC;



-- 20.	Determine the top 3 product categories that have shown the highest increase in sales over the past year compared to the previous year. (SQL)
WITH yearly_category_sales AS (
    SELECT
        `Product Category`,
        `Year Number` AS year,
        SUM(`Sale Price`) AS total_sales
    FROM orders
    GROUP BY `Product Category`, `Year Number`
),
yearly_growth AS (
    SELECT
        y1.`Product Category`,
        y1.year AS current_year,
        y1.total_sales AS current_year_sales,
        y2.total_sales AS previous_year_sales,
        (y1.total_sales - y2.total_sales) AS sales_increase
    FROM yearly_category_sales y1
    JOIN yearly_category_sales y2
        ON y1.`Product Category` = y2.`Product Category`
       AND y1.year = y2.year + 1
)
SELECT
    `Product Category`,
    current_year,
    current_year_sales,
    previous_year_sales,
    sales_increase
FROM yearly_growth
ORDER BY sales_increase DESC
LIMIT 3;



