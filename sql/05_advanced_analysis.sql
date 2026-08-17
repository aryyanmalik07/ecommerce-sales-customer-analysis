
-- ============================================
-- 5.    Advanced Analytics
-- ============================================

# Q. Which customers have generated more revenue than the average customer revenue? #

with avg_rev as ( select customer_id,sum(Revenue) as total_rev from sales_cleaned group by customer_id )
select customer_id from avg_rev where total_rev > ( select avg(total_rev) from avg_rev);

# Q. Rank customers based on their total revenue. # 

select customer_id,total_revenue,dense_rank() over ( order by total_revenue desc)as Ranks from
(select customer_id,sum(Revenue) as total_revenue from sales_cleaned group by customer_id) as rev;

# Q. How does cumulative revenue grow throughout the year? #

Select month,Months,total_revenue,sum(total_revenue) over (order by month) as Commulative_revenue 
from (select month,date_format(order_date,'%M') as Months,sum(Revenue) as total_revenue from sales_cleaned 
group by date_format(order_date,'%M'),month)as tot group by month,months,total_revenue;

# Q. How much did revenue increase or decrease compared with the previous month? #

Select months,total_revenue,Previous_Month,total_revenue - Previous_month as Changes from 
(Select months,total_revenue,lag(total_revenue) over (order by months) as Previous_Month 
from (select month as months,sum(Revenue) as total_revenue from sales_cleaned 
group by months)as tot group by months,total_revenue) as total group by months,total_revenue,Previous_Month;