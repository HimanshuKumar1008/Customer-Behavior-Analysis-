create database customer;
use customer;

select * from cust;

-- What is the total revenue generated?

select sum(purchase_amount) as total_revenue
from cust; 

-- Which product category generates the highest revenue?

select category,sum(purchase_amount) as revenue
from cust
group by category
order by revenue desc;

-- Which gender spends more on shopping?

select gender,sum(purchase_amount) as total_spendings
from cust
group by gender;

-- Which age group spends the most?

select age_group, sum(purchase_amount) as spendings
from cust
group by age_group
order by spendings desc;

select * from cust; 

-- Top 10 customers by purchase amount

select customer_id, sum(purchase_amount) as total_spent
from cust
group by customer_id
order by total_spent desc
limit 10;

-- Which city/location has highest sales?

select location, sum(purchase_amount) as sales
from cust
group by location
order by sales desc;

-- Average purchase amount per customer

select avg(purchase_amount) as avg_purchase
from cust;

-- Which product category is most purchased?

select category, count(*) as total_orders
from cust
group by category
order by total_orders desc;

-- Repeat customers (customers who purchased more than once)    

select customer_id, count(*) as total_order
from cust
group by customer_id
having count(*) > 1;

-- Payment method most used

select payment_method, count(*) as usage_count
from cust
group by payment_method
order by usage_count desc;

--  Average spending by gender and category.

select category, gender, sum(purchase_amount) as spendings
from cust
group by category,gender;

-- Highest single purchase

select * from cust 
order by purchase_amount desc
limit 1;

-- Number of orders per customer

select customer_id, count(*) as order_count
from cust 
group by customer_id
order by order_count desc;

-- Revenue contribution by each category (percentage)

SELECT Category,
       SUM(Purchase_Amount) AS Revenue,
       (SUM(Purchase_Amount) / 
       (SELECT SUM(Purchase_Amount) FROM cust)) * 100 AS Revenue_Percentage
FROM cust
GROUP BY Category;

 


 

