/*How many total transactions are recorded?*/
select count(*) as Total_Transactions
from `mobile sales data`;

/*How many unique mobile brands are available?*/
select count(distinct brand) as Total_Brands
from `mobile sales data`;

/*What are the different mobile brands?*/
select distinct(brand)
from `mobile sales data`
order by brand; 

/*Are there any duplicate transactions?*/
select 'transaction id', count(*) as Duplicate_Transaction
from `mobile sales data`
group by 'Transaction id'
having count(*)>1;

/*Are there any missing values?*/
SELECT
    COUNT(*) - COUNT(brand) AS Missing_Brand,
    COUNT(*) - COUNT(city) AS Missing_City,
    COUNT(*) - COUNT(`Customer Age`) AS Missing_Age,
    COUNT(*) - COUNT(`Payment Method`) AS Missing_Payment,
    COUNT(*) - COUNT(`Mobile Model`) AS Missing_Model
FROM `mobile sales data `;

/* What is the minimum and maximum mobile price?*/
select 
min(`Price Per Unit`) as Minimun_price,
max(`Price Per Unit`) as Maximun_price,
round(avg(`Price Per Unit`),2) as Average_price
from `mobile sales data`; 

/*What is the total revenue generated?*/
select 
round(sum(`Units sold`*`Price Per Unit`),2) as Total_revenue
from `mobile sales data`; 

/*How many total mobile units were sold?*/
select sum(`Units Sold`) as Total_Mobiles_Sold
from `mobile sales data`; 

/*What is the average transaction value? */
select 
round(avg(`Units sold`*`Price Per Unit`),2) as Average_Transaction_Value
from `mobile sales data`; 

/*Which year generated the highest revenue? */
select Year, round(sum(`Units sold`*`Price Per Unit`),2) as total_revenue
from `mobile sales data`
group by Year
order by total_revenue desc; 


/*Which mobile brand generates the highest revenue?*/
select brand, round(sum(`Units Sold`*`Price Per Unit`),2) as Total_revenue
from `mobile sales data`
group by brand
order by Total_revenue desc; 

/*Which brand sells the highest number of units? */
select brand, sum(`Units Sold`) as Total_Units
from `mobile sales data`
group by brand
order by Total_units desc; 

/* What is the revenue contribution percentage of each brand? */
select brand, 
round(sum(`Units Sold`*`Price Per Unit`),2) as revenue,
round(sum(`Units Sold`*`Price Per Unit`)*100 / (select sum(`Units Sold`*`Price Per Unit`) from `mobile sales data`),2) as revenue_percentage
from `mobile sales data`
group by Brand
order by revenue_percentage desc; 

/*Which city generates the highest revenue?*/
select city, round(sum(`Units Sold`*`Price Per Unit`),2) as revenue, SUM(`Units Sold`) AS Total_Units
from `mobile sales data`
group by city
order by revenue desc
limit 5; 

/* Which cities have the lowest sales? */
select city, round(sum(`Units Sold`*`Price Per Unit`),2) as revenue, SUM(`Units Sold`) AS Total_Units
from `mobile sales data`
group by city
order by revenue asc
limit 5;


/* Which city has the highest average customer rating? */
select city, round(avg(`Customer Ratings`),2) as Average_ratings
from `mobile sales data`
group by city
order by Average_ratings desc
limit 5;

/* Which age group purchases the most mobile phones? */
SELECT
    CASE
        WHEN `Customer Age` BETWEEN 18 AND 24 THEN '18-24'
        WHEN `Customer Age` BETWEEN 25 AND 34 THEN '25-34'
        WHEN `Customer Age` BETWEEN 35 AND 44 THEN '35-44'
        WHEN `Customer Age` BETWEEN 45 AND 54 THEN '45-54'
        ELSE '55+'
    END AS Age_Group,
COUNT(*) AS Total_Transactions, SUM(`Units Sold`) AS Total_Units
FROM `mobile sales data`
GROUP BY Age_Group
ORDER BY Total_Units DESC; 

/* What is the average age of customers? */
select round(avg(`Customer Age`),2) as Customer_Average_Age
from `mobile sales data`; 

/*Which payment method is most popular?  */
SELECT `Payment Method`,COUNT(*) AS Total_Transactions
FROM `mobile sales data`
GROUP BY `Payment Method`
ORDER BY Total_Transactions DESC; 

/*What is the customer satisfaction distribution? */
SELECT `Customer Ratings`, COUNT(*) AS Total_Customers,
    ROUND(COUNT(*) * 100.0 /(SELECT COUNT(*) FROM `mobile sales data`),2
) AS Percentage
FROM `mobile sales data`
GROUP BY `Customer Ratings`
ORDER BY `Customer Ratings` desc; 

/*Which mobile model generates the highest revenue?  */
select `Mobile Model` , round(sum(`units Sold`*`price per unit`),2) as revenue
from `mobile sales data`
group by `mobile model`
order by revenue desc
limit 5; 

/* Which mobile model has the highest customer rating?  */
 SELECT `Mobile Model`, ROUND(AVG(`Customer Ratings`), 2) AS Average_Rating,
 COUNT(*) AS Total_Transactions
FROM `mobile sales data`
GROUP BY `Mobile Model`
ORDER BY Average_Rating DESC
limit 5; 

/*Which month generates the highest revenue? */
select month , round(sum(`units sold`*`price per unit`),2) as revenue
from `mobile sales data`
group by month
order by revenue desc
limit 5; 

/* Which day of the week has the most transactions? */
select `day name`, count(*) as Total_Transactions
from `mobile sales data`
group by `day name`
order by Total_Transactions desc; 

