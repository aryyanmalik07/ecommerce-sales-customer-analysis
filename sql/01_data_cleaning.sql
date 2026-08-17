
-- ============================================
-- 1. DATA CLEANING & PREPARATION
-- ============================================

# Changing customers table signup_date(text) format into date format #

select str_to_date('15 May 2023','%d %b %Y');
Select *,str_to_date(signup_date,'%d %M %Y')as Converted_date from customers;
describe customers;
select count(signup_date) from customers where STR_TO_DATE(signup_date, '%d %M %Y') is null;

Alter table customers add signup_dates date;

set sql_safe_updates = 0;

update customers set signup_dates = str_to_date(signup_date,'%d %M %Y');
Alter table customers drop column signup_date;
Alter table customers change column signup_dates signup_date date;
describe customers;

# Changing orders table order_date(text) format into date format #

describe orders;

select * from orders;
Alter table orders add order_dates date;
update orders set order_dates = order_date;
Alter table orders drop column order_date;
Alter table orders change column order_dates order_date date;

# Changing sales_cleaned table order_date(text) format into date format #

describe sales_cleaned;

select * from sales_cleaned;
Alter table sales_cleaned add order_dates date;
update sales_cleaned set order_dates = order_date;
Alter table sales_cleaned drop column order_date;
Alter table sales_cleaned change column order_dates order_date date;
