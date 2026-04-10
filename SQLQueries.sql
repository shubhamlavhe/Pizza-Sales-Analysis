
select sum(total_price) as total_revenue from pizza_sales;

select * from pizza_sales;

select sum(total_price) / count(distinct order_id) as average_order_values from pizza_sales;
 
select sum(quantity) as total_pizza_sold from pizza_sales;

select count(distinct order_id) as total_orders from pizza_sales;

select cast(cast(sum(quantity) as decimal(10,2)) / cast(count(distinct order_id) as decimal(10,2)) as decimal(10,2)) as average_pizza_per_order from pizza_sales;

select datename(dw, order_date) as order_day , count(distinct order_id) as total_order
from pizza_sales 
group by datename(dw,order_date);

select datename(month ,order_date) as order_month , count(distinct order_id) as total_order 
from pizza_sales
group by datename(month , order_date) 
order by total_order desc;

select pizza_category , sum(total_price) * 100 / (select sum(total_price) from pizza_sales) as total_sales_percentage 
from pizza_sales
group by pizza_category;

select pizza_size , sum (total_price) * 100 / (select sum(total_price) from pizza_sales) as sales_percentage_by_size 
from pizza_sales
group by pizza_size
order by sales_percentage_by_size desc;

select top 5 pizza_name , sum(total_price) as total_revenue 
from pizza_sales
group by pizza_name
order by total_revenue;

select top 5 pizza_name , sum(total_price) as total_revenue 
from pizza_sales
group by pizza_name
order by total_revenue desc; 

select top 5 pizza_name , sum(quantity) as total_quantity
from pizza_sales
group by pizza_name
order by total_quantity desc; 


select top 5 pizza_name , sum(quantity) as total_quantity
from pizza_sales
group by pizza_name
order by total_quantity;

select top 5 pizza_name , sum(distinct order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders desc;

select top 5 pizza_name , sum(distinct order_id) as total_orders
from pizza_sales
group by pizza_name
order by total_orders ;





