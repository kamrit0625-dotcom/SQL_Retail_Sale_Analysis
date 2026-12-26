-- SQL RETAIL ANALYSIS PROJECT 

-- CREATE DATABASE
create database sql_project1;

-- COMMAND TO USE DATABASE 
use sql_project1;

-- CREATE TABLE 
drop table if exists retail_slaes;
create table retail_sales(
	transactions_id int primary key ,
	sale_date date,
	sale_time time,	
	customer_id int,
	gender varchar(15),	
	age int,	
	category varchar(50),	
	quantity int,	
	price_per_unit	float,
	cogs float,
	total_sale float
)

-- Data of retail sales are imported in table 

-- DATA EXPLORATION 
select*from retail_sales;

select * from retail_sales
limit 10;

select count(*) from retail_sales;

-- DATA CLEANING 
select * from retail_sales
where 
     transactions_id is null 
     or
     sale_date is null 
     or 
     sale_time is null
     or 
     customer_id is null
     or 
     gender is null
     or
     age is null
     or 
     category is null
     or 
     quantiy is null
     or 
     cogs is null
     or
     total_sale is null;
     

-- DATA EXPLORATION

-- How many number of total sales?
select count(*)  as total_sales from retail_sales;

-- How many unique customers we have?
select count(distinct customer_id) as total_customers from retail_sales;
select count(distinct category) as total_customers from retail_sales;
select distinct customer_id as total_customers from retail_sales;

-- DATA ANALYSIS AS SOME BUSINESS KEY PROBLEMS 
-- Q1 write a sql query to retrieve all columns for sales made on '2022-11-05'.

select * from retail_sales 
where sale_date ='2022-11-05';

-- Q2 write a sql query to retrieve all transactions where the categgory is clothing and the quantity sold is more then 10 in the month of nov-2022 .

select  * from retail_sales
where category="clothing"
and
sale_date like '2022-11%' 
and quantiy>3;

-- Q3 write a sql query to calculate the total sales for each category.
select category,sum(total_sale) as total_sales ,count(total_sale) as total_orders from retail_sales group by category;

-- Q4 write a sql query to find the average age of customers who purchased items from the 'beauty' category.
select category, round(avg(age),2)as avg_age from retail_sales where category='beauty'

-- Q5 write a sql query  to find all transactions where the total_sale is greater than 1000.
select * from retail_sales where total_sale>1000;

-- Q6 write a sql query to find the total no. of transactions transaction_id made by each gender in each category .
select category , gender,count(*) as transaction_count from retail_sales group by category,gender 
order by category;

-- Q7 write a sql query to calculate the average sale for each month ,find out the best sailing month in each year.	
select year,month,avg_sales from (
	select
		year(sale_date)as year,
		month(sale_date)as month,
		round(avg(total_sale),2) as avg_sales,
		rank() over(partition by year(sale_date) order by avg(total_sale) desc) as ranks
		from retail_sales
		group by year,month
		)
    as table1
    where ranks = 1;

-- Q8 write a sql query to find top customer based on the highest total sales 
select 
customer_id, 
sum(total_sale) as total_sales,
rank() over(order by sum(total_sale) desc) as ranks 
from retail_sales
group by customer_id
limit 5

-- Q9 write sql query to find the number of unique customers who purchase items from each category.
select 
category,
count(distinct customer_id) as unique_customer
from retail_sales
group by category 

-- Q10 write a sql query to create each shift and number of orders (example morning <=12,afternoon between 12 & 17 ,evening > 17)
with hourly_sales 
as(
	select *,
		case 
			when hour(sale_time)< 12 then 'Morning'
			when hour(sale_time) between 12 and 17 then 'Afternoon'
			else 'Evening'
		end as shift 
from retail_sales
)
select shift , count(*) as total_orders from hourly_sales
group by shift
order by shift asc ;

-- END OF THE PROJECT
