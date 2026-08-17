
-- ============================================
-- 2. CUSTOMER & ORDER OVERVIEW
-- ============================================

# Q. How many unique orders have we received in total? #

Select count(distinct order_id) from orders;

# Q. How many unique customers have placed an order? #

Select count(distinct customer_id) from orders;

# Q. How many orders are there for each order status? #

Select status,count(order_id) as total_orders from orders group by status;
 
# Q. How many orders were placed in each year? #

Select count(order_id) as total_orders,date_format(order_date,'%Y') as Years 
from orders group by date_format(order_date,'%Y');

# Q. Which month had the highest number of orders? #

Select count(order_id) as total_orders,date_format(order_date,'%M') as Months 
from orders group by date_format(order_date,'%M') order by total_orders desc limit 1;

# Q. Which country has the most customers? #
select count(distinct customer_id) as total_customers,country 
from customers group by country order by total_customers desc limit 1;

# Q. How many orders has each country generated? #
select count(o.order_id) as total_orders,c.country from customers c 
left join orders o on c.customer_id = o.customer_id group by country;

# Q. How would you classify customers based on the number of orders they have placed? #

select customer_id,count(order_id) as total_orders, case when count(order_id) = 1 then 'One_Time Customer'
when count(order_id) >1 and count(order_id) <6 then 'Regular Customer' when count(order_id)>5 then 'Frequent Customer'
else 'No Customer' end as customer_type  from orders group by customer_id order by customer_type desc; 

# Q.How many customers belong to each customer type? #

select customer_type,count(customer_type) as number_of_customers from (select  case when count(order_id) = 1 then 'One_Time Customer'
when count(order_id) >1 and count(order_id) <6 then 'Regular Customer' when count(order_id)>5 then 'Frequent Customer'
else 'No Customer' end as customer_type  from orders group by customer_id ) as total_orders group by customer_type;

# Q. Are there any customers who have never placed an order? #

select c.customer_id,c.country,o.order_id from customers c left join orders o on c.customer_id = o.customer_id 
where order_id is null;

# Q. How many customers are One-Time, Regular, and Frequent customers, and what percentage of customers does each type represent? #

select customer_type,number_of_customers,round(number_of_customers * 100 /sum(number_of_customers) over (),2
) AS percentage from (
select customer_type,count(customer_type) as number_of_customers from 
(select  
case when count(order_id) = 1 then 'One_Time Customer'
when count(order_id) between 2 and 5 then 'Regular Customer' 
when count(order_id)>5 then 'Frequent Customer'
else 'No Customer' 
end as customer_type  from orders group by customer_id ) 
as total_orders group by customer_type)as customer_seqments;