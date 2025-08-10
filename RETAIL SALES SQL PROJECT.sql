CREATE DATABASE retail_sales;

create table RETAIL_SALES
		( 
	         transaction_id INT PRIMARY KEY,
             sales_date DATE,
             sale_time TIME,
             customer_id INT,
			gender VARCHAR(15),
             age INT,
            product_category   VARCHAR(50),
            quantity           INT,
            price_per_unit FLOAT,
            cogs FLOAT,
             total_sales FLOAT
);

SELECT*FROM retail_sales;

-- data explolration
'Q1,how many sales we have'

SELECT COUNT(*) FROM retail_sales;

'Q2.how many customers we have'

SELECT COUNT(customer_id) FROM retail_sales;

'Q3.how many unique customers we have'

SELECT COUNT(DISTINCT customer_id) AS total_sales FROM retail_sales;

-- data analyze
-- Q1.find out sales made on 2022-11-05
SELECT*
FROM retail_sales
WHERE sales_date= '2022-11-05';

-- Q2.find out where category is clothing and sales are more than 10 in the month of nov 2022

SELECT*
FROM retail_sales
WHERE product_category='Clothing'
  AND quantity >= 4
  AND MONTH(sales_date) = 11
  AND YEAR(sales_date) = 2022;
  
  -- Q3.find out total sales for each category
  
  SELECT
     product_category,
     SUM(total_sales) AS net_sales
     FROM  retail_sales
     GROUP BY product_category;
     
     -- Q4.find out average age who purchased beauty products
     
     SELECT
       ROUND(AVG (age),2) AS avg_age
       FROM retail_sales
       WHERE product_category='Beauty'
       
	-- Q5.find all transactions where total sales is more than 1000
       
	SELECT *,
       quantity * price_per_unit AS total_sales
FROM retail_sales
WHERE quantity * price_per_unit > 1000;

-- Q6.find total number of transaction made by each gender and by each category

SELECT
   product_category,
    gender,
     COUNT(*) AS total_trans
     FROM retail_sales
     GROUP BY product_category,
              gender;
              
 -- Q7.caculate average sales for each month.find out best selling month.
 
 SELECT
   YEAR (sales_date) AS year,
  MONTH (sales_date) AS month,
     AVG(quantity*price_per_unit) AS avg_total_sale
      FROM retail_sales
      GROUP BY year(sales_date),month(sales_date)
      ORDER BY year,month;
      
      -- Q8. find out top 5 customers based on the highest sales
      
      SELECT
	       customer_id,
           SUM(quantity*price_per_unit) AS total_sales
           FROM retail_sales
           GROUP BY customer_id
           ORDER BY total_sales DESC
           LIMIT 5;
           
	-- Q9.find out unique customers who purchased items from different categories
    
    SELECT
        category,
        COUNT(DISTINCTcustomer_id)
     FROM retail_sales
     GROUP BY category;
     
     -- Q10.create each shift and number of orders(example <= 12 , after noon between 12 & 7,evening > 7)
     
WITH hourly_sales
AS 
(
SELECT *,
           CASE  
              WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'morning' 
             WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'afternooon'
             ELSE 'evening'
	END AS shift
FROM retail_sales
)
SELECT 
  shift,
COUNT(*) AS total_orders
FROM hourly_sales
GROUP BY shift
           
           
	-- END OF PROJEJCT
           