CREATE DATABASE retail_data;
USE retail_data;

## Load Data - Create tables to store the retail transaction data
select * from retail_data;

## Set ct_customer as the datetime field while loading the data and apply the appropriate date format
SELECT Dt_Customer from retail_data;
ALTER TABLE retail_data ADD COLUMN
          Dt_Customers DATETIME;
          
UPDATE retail_data
       SET Dt_Customers =
            str_to_date(Dt_Customer, '%d-%m-%Y %H:%i:%s');
            
ALTER TABLE retail_data DROP COLUMN
Dt_Customer;

ALTER TABLE retail_data CHANGE COLUMN
    Dt_Customers Dt_Customer datetime;
    
ALTER TABLE retail_data
      MODIFY COLUMN Dt_Customer DATETIME AFTER
      Teenhome;
SELECT * FROM retail_data;

### Calculate the total number of customer encounters in the marketing campaign dataset
SELECT COUNT(*) AS total_encounters
FROM retail_data;

### Identify the top 10 most purchased products in the dataset, such as Wines, Meat Products, etc.
SELECT 'MntWines' AS Product, SUM(MntWines) AS Total FROM retail_data
UNION
SELECT 'MntMeatProducts', SUM(MntMeatProducts) FROM retail_data
UNION
SELECT 'MntFruits', SUM(MntFruits) FROM retail_data
UNION
SELECT 'MntFishProducts', SUM(MntFishProducts) FROM retail_data
UNION
SELECT 'MntSweetProducts', SUM(MntSweetProducts) FROM retail_data
UNION
SELECT 'MntGoldProds', SUM(MntGoldProds) FROM retail_data
ORDER BY Total DESC
LIMIT 10;

### Find the count of response values
SELECT Response, COUNT(*) AS count_of_response
FROM retail_data
GROUP BY Response;

### Determine the distribution of customers based on their education level and marital status
SELECT Education, Marital_Status, COUNT(*) AS No_of_customer
FROM retail_data
GROUP BY Education, Marital_Status;

### Identify the average income of customers who participated in the marketing campaign
SELECT round(AVG(Income),2) AS avg_income
FROM retail_data
WHERE Response = 1;

### Calculate the total number of promotions accepted by customers in each campaign
SELECT
    SUM(AcceptedCmp1) AS cmp1_total,
    SUM(AcceptedCmp2) AS cmp2_total,
    SUM(AcceptedCmp3) AS cmp3_total,
    SUM(AcceptedCmp4) AS cmp4_total,
    SUM(AcceptedCmp5) AS cmp5_total
FROM retail_data;

### Identify the distribution of customers' responses to the last campaign
SELECT Response, COUNT(*) AS No_of_customer
FROM retail_data
GROUP BY Response;

### Calculate the average number of children and teenagers in customers' households
SELECT
    AVG(Kidhome) AS avg_kids,
    AVG(Teenhome) AS avg_teens
FROM retail_data;

### Create an Age column by subtracting year_birth from the current year
ALTER TABLE retail_data ADD COLUMN Age INT;

UPDATE retail_data
SET Age = YEAR(CURDATE()) - Year_Birth;

---- Re-Arrange "Age" column position
ALTER TABLE retail_data       
      MODIFY COLUMN Age INT AFTER
      Year_Birth;

SELECT * FROM RETAIL_DATA;

### Create Age_group columns based on the below condition:
--- WHEN Age BETWEEN 18 AND 25 THEN '18-25' --- WHEN Age BETWEEN 26 AND 35 THEN '26-35' --- WHEN Age BETWEEN 36 AND 45 THEN '36-45' --- WHEN Age BETWEEN 46 AND 55 THEN '46-55'
--- ELSE '56+'
ALTER TABLE retail_data ADD COLUMN Age_Group VARCHAR(10);
UPDATE retail_data
SET Age_Group = CASE
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 26 AND 35 THEN '26-35'
    WHEN Age BETWEEN 36 AND 45 THEN '36-45'
    WHEN Age BETWEEN 46 AND 55 THEN '46-55'
    ELSE '56+'
END;

---- Re-Arrange "Age_Group" column position
ALTER TABLE retail_data
      MODIFY COLUMN Age_Group VARCHAR(10) AFTER
      Age;      

SELECT * FROM retail_data;

### Determine the average number of visits per month for customers in each age group
SELECT Age_Group, AVG(NumWebVisitsMonth) AS avg_monthly_visits
FROM retail_data
GROUP BY Age_Group;







