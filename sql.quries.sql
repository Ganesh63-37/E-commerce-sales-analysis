create database ecommerce_project;
use ecommerce_project;
-- select * from ecommerce_orders_clean;

rename table ecommerce_orders_clean to orders;

select * from orders;

-- total revenue
select(sum(net_sales)) as revenue
from orders where order_status not in ('Cancelled','Returned');

-- total orders
select count(*) as total_orders
from orders where order_status not in ('Cancelled','Returned');

-- average order values
select avg(net_sales) as average_order_value
from orders where order_status not in ('Cancelled','Returned');


-- revenue by category
select product_category, round(sum(net_sales),0)as revenue 
from orders 
where order_status not in ('Cancelled','Returned')
group by product_category
order by revenue desc;

-- city rank  by revenue
select city,round(sum(net_sales),0) as revenue
from orders 
where order_status not in ('Cancelled','Returned')
group by city
order by revenue desc;

-- monthly revenue trend
select order_year, order_month, 
round(sum(net_sales),0) as revenue
from orders where order_status not in ('Cancelled','Returned')
group by order_year,order_month
order by  order_year,order_month;

-- cancelation and return rate by category
select product_category,
round(100* sum(order_status in ('Cancelled','Returned'))/count(*),1) as loss_rate_pct
from orders group by product_category order by loss_rate_pct desc;

-- payment method share
select payment_method, count(*) orders,
round(100* count(*)/(select count(*) from orders),1) as pct 
from orders 
group by payment_method 
order by orders desc;

-- loyal customers
select count(*) as repeted_customers from
(select customer_id from orders group by customer_id having count(*)>1) t;

-- top three product in each category (window function) used
select * from (
	select product_category,product_name, round(sum(net_sales),0) as revenue,
    rank() over(partition by product_category order by sum(net_sales)desc) as rnk
    from orders where order_status not in ("Cancelled","Returned")
    group by product_category,product_name)t
    where rnk<= 3;
    