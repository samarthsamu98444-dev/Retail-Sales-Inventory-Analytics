select * from retail_sales;


SELECT
    Category,
    "Weather Condition",
    SUM("Units Sold") AS total_units_sold
FROM retail_sales
WHERE "Weather Condition" IN ('Sunny', 'Rainy')
GROUP BY Category, "Weather Condition"
ORDER BY total_units_sold DESC;


select Category, SUM("Units Sold") AS total_units_sold
from retail_sales
group by Category
order by total_units_sold desc;

select Category,Region, SUM("Units Sold") AS total_units_sold
from retail_sales
group by Category,Region
order by total_units_sold desc;

select Category ,
sum("Units sold") as total_units_sold,
sum("Units Ordered") as total_units_ordered,
sum("Units sold" - "Units Ordered") as difference,
case 
when sum("Units sold">"Units Ordered") then 'Sold more than ordered'
when sum("Units sold"<"Units Ordered") then 'Ordered more than sold'
else 'Sold equals ordered'
end as comparison
from retail_sales
group by Category
order by total_units_sold desc;


select   Category,
case 
when Price < "Competitor Price" then 'Lower than competitor'
when Price > "Competitor Price" then 'Higher than competitor'
else 'Same as competitor'
end as price_comparison
from retail_sales
group by Category;

SELECT
Category,
 CASE
     WHEN Price > "Competitor Pricing" THEN 'Higher'
    WHEN Price < "Competitor Pricing" THEN 'Lower'
    ELSE 'Equal'
 END AS price_position,
COUNT(*) AS record_count
FROM retail_sales
GROUP BY
    Category,
    price_position
ORDER BY
    Category,
    record_count DESC;
    



WITH discount_analysis AS (
SELECT
    CASE
        WHEN Discount = 0 THEN '0%'
         WHEN Discount <= 5 THEN '1-5%'
       WHEN Discount <= 10 THEN '6-10%'
        WHEN Discount <= 15 THEN '11-15%'
        WHEN Discount <= 20 THEN '16-20%'
       ELSE '21-25%'
        END AS discount_band,
        "Units Sold"
    FROM retail_sales
)

SELECT
    discount_band,
    COUNT(*) AS total_records,
    ROUND(AVG("Units Sold"), 2) AS avg_units_sold,
    SUM("Units Sold") AS total_units_sold
FROM discount_analysis
GROUP BY discount_band
ORDER BY avg_units_sold DESC;


select Category, Promotion, avg("units Sold") as avg_units_sold, sum("Units Sold") as total_units_sold
from retail_sales
group by Category, Promotion
order by    avg_units_sold desc;

select Category,"Weather Condition",  sum("Units Sold") as total_units_sold,AVG("Units Sold") as avg_units_sold
from retail_sales
group by  Category,"Weather Condition" 
order by total_units_sold desc;

select Category,"Weather condition",
count(*) as total_orders,
round(avg(Demand),2) as avg_demand,
round(avg("Units Sold"),2)as avg_units_sold,
round(avg("Units Ordered"),2) as avg_units_ordered

from retail_sales
group by Category,"Weather condition"
order by Category,avg_demand desc;



SELECT
    MIN(Date) AS first_date,
    MAX(Date) AS last_date,
    COUNT(*) AS total_records,
    COUNT(DISTINCT Date) AS distinct_dates,
    ROUND(
        julianday(MAX(Date)) - julianday(MIN(Date)) + 1,
        0
    ) AS calendar_days
FROM retail_sales;

SELECT
    strftime('%Y', Date) AS year,
    strftime('%m', Date) AS month,
    COUNT(DISTINCT Date) AS recorded_days,  
    COUNT(*) AS total_records,
    ROUND(AVG("Units Sold"), 2) AS avg_daily_record_sales,
    SUM("Units Sold") AS total_units_sold
FROM retail_sales
GROUP BY
    strftime('%Y', Date),
    strftime('%m', Date)
ORDER BY year,total_units_sold DESC;


select  Date, 
 count(*) as total_records
from retail_sales
group by Date
order by Date;

select strftime('%Y',Date) as year,
strftime('%m',Date) as month,
avg("Units Sold") as avg_units_sold,
sum("Units Sold") as total_units_sold,
sum("Units Ordered") as total_units_ordered,
avg("Inventory Level") as avg_inventory_level,
count(*) as total_records
from retail_sales
group by strftime('%Y-%m',Date)
order by  year,avg_units_sold desc;




select  Category,"store ID",

sum("Units Sold") as total_units_sold,
avg("Units Sold") as avg_units_sold
from retail_sales
group by "store ID", Category   
order by category,total_units_sold desc;

SELECT
    strftime('%Y', Date) AS year,
    Category,
    ROUND(AVG("Inventory Level"), 2) AS avg_inventory,
    ROUND(AVG("Units Sold"), 2) AS avg_units_sold,
    ROUND(AVG(Demand), 2) AS avg_demand
FROM retail_sales
GROUP BY year, Category
ORDER BY year, avg_inventory DESC;

select "Store ID"   ,
sum("Units Sold") as total_units_sold,
avg("Units Sold") as avg_units_sold,
sum("Units Ordered") as total_units_ordered,    
avg("Inventory Level") as avg_inventory_level,
avg("Demand") as avg_demand
from retail_sales
group by "Store ID"
order by total_units_sold desc;

select "Store ID", Category,
sum("Units Sold") as total_units_sold,
avg("Units Sold") as avg_units_sold,
sum("Units Ordered") as total_units_ordered,    
avg("Inventory Level") as avg_inventory_level,
avg("Demand") as avg_demand
from retail_sales
group by "Store ID", Category
order by "Store ID", total_units_sold desc;

select "Store ID",
sum("Units Sold") as total_units_sold,
rank()over(order by sum("Units Sold")desc) as sales_rank
from retail_sales
group by "Store ID";


select "Store ID",strftime('%Y-%m',Date) as month,

sum("Units Sold") as total_units_sold,
rank()over(order by sum("Units Sold")desc) as sales_rank
from retail_sales
group by "Store ID", strftime('%Y-%m',Date)
order by month,total_units_sold desc;

SELECT
    "Product ID",
    "Category",
    SUM("Units Sold") AS total_units_sold,
    ROUND(AVG("Price"), 2) AS avg_price
FROM retail_sales
GROUP BY "Product ID", "Category"
ORDER BY total_units_sold DESC
LIMIT 10;

SELECT
    "Store ID",
    SUM("Units Sold") AS total_units_sold,
    SUM("Units Ordered") AS total_units_ordered,
    SUM("Units Sold") - SUM("Units Ordered") AS sales_order_gap
FROM retail_sales
GROUP BY "Store ID"
ORDER BY sales_order_gap DESC;

select*from(
select Region, Category,
sum("Units Sold") as total_units_sold,
rank()over(partition by Region order by sum("Units Sold") desc) as sales_rank
from retail_sales
group by Region, Category)
where sales_rank = 1
order by Region ,total_units_sold desc;


