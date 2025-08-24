--CREATING THE TABLE
CREATE TABLE retail_sales(
		transactions_id	INT PRIMARY KEY,
		sale_date DATE ,
		sale_time TIME,
		customer_id	INT,
		gender VARCHAR(15),
		age INT,
		category VARCHAR(15),
		quantity INT,
		price_per_unit FLOAT,
		cogs FLOAT,
		total_sale FLOAT
);

----- DATA CLEANING

SELECT * FROM retail_sales
where 
transactions_id is null
or
sale_date is null
or
gender is null
or category is null
or quantity is null
or cogs is null
or total_sale is null
---
delete from retail_sales
where 
transactions_id is null
or
sale_date is null
or
gender is null
or category is null
or quantity is null
or cogs is null
or total_sale is null;

------- DATA EXPLORATION

-----HOW MANY SALES DO WE HAVE?
select count(*) as total_sale from retail_sales

-----HOW MANY UNIQUE CUSTOMERS DO WE HAVE?
select count(DISTINCT customer_id) from retail_sales

----HOW MANY CATEGORIES DO WE HAVE?
select DISTINCT category from retail_sales


---- DATA ANALYSIS & BUSINESS KEY PROBLEMS AND SOLUTIONS

--Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from retail_sales 
where sale_date ='2022-11-05';

--Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
select * from retail_sales 
where category='Clothing' and quantity>=4 and to_char(sale_date,'YYYY-MM')='2022-11'

--Write a SQL query to calculate the total sales (total_sale) for each category.
select category, sum(total_sale) from retail_sales
group by category 

--Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select round(avg(age),2) from retail_sales 
where category='Beauty';

--Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales
where total_sale>1000

--Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select  gender, category, count(transactions_id) from retail_sales
group by gender, category

--Write a SQL query to find the top 5 customers based on the highest total sales.
select customer_id, sum(total_sale) from retail_sales
group by customer_id
order by sum(total_sale) desc
limit 5;

--Write a SQL query to find the number of unique customers who purchased items from each category.
select category, count(distinct customer_id) from retail_sales 
group by category

--Findings

--**Customer Demographics**: The dataset includes customers from various age groups, with sales distributed across different categories such as Clothing and Beauty.
--**High-Value Transactions**: Several transactions had a total sale amount greater than 1000, indicating premium purchases.
--**Sales Trends**: Monthly analysis shows variations in sales, helping identify peak seasons.
--**Customer Insights**: The analysis identifies the top-spending customers and the most popular product categories.

--Reports

--Sales Summary**: A detailed report summarizing total sales, customer demographics, and category performance.
--Trend Analysis**: Insights into sales trends across different months and shifts.
--Customer Insights**: Reports on top customers and unique customer counts per category.

--Conclusion

--This project serves as a comprehensive introduction to SQL for data analysts, covering database setup, data cleaning, exploratory data analysis, and business-driven SQL queries. The findings from this project can help drive business decisions by understanding sales patterns, customer behavior, and product performance.


