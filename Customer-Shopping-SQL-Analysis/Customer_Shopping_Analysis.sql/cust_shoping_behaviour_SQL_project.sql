/* Database Creation */
create database cust_shoping;

use cust_shoping;

create table cust_shoping(
Customer_ID int primary key,
Age	int ,
Gender varchar(10),
Item_Purchased varchar(20),
Category varchar(20),
Purchase_Amount_USD int,
Location varchar(20),
Size varchar(20),
Color varchar(20),
Season	varchar(20),
Review_Rating int,
Subscription_Status varchar(20),	
Shipping_Type varchar(20),	
Discount_Applied varchar(20),
Promo_Code_Used	varchar(20),
Previous_Purchases int,
Payment_Method varchar(20),
Frequency_of_Purchases varchar(20));

select * from cust_shoping;
select count(customer_id) as Total_Customers from cust_shoping;


select count(*) as Total_Customers from cust_shoping;

/* Data Cleaning Queries */

/* check missing values */
SELECT count(*)
FROM cust_shoping
WHERE Customer_ID IS not NULL;

/* check duplicate records */
SELECT Customer_ID, COUNT(*)
FROM cust_shoping
GROUP BY Customer_ID
HAVING COUNT(*) > 1;


/* Exploratory Data Analysis */

/* Total Revenue */
SELECT SUM(Purchase_Amount_USD) AS Total_Revenue
FROM cust_shoping;

/* Average Purchase Amount    */
SELECT AVG(Purchase_Amount_USD) AS Avg_Purchase
FROM cust_shoping;


/* Revenue by Category   */
SELECT
    Category,
    SUM(Purchase_Amount_USD) AS Revenue
FROM cust_shoping
GROUP BY Category
ORDER BY Revenue DESC;

/* Revenue by Gender  */
SELECT
    Gender,
    SUM(Purchase_Amount_USD) AS Revenue
FROM cust_shoping
GROUP BY Gender;

/*Top 10 Purchased Products */
SELECT
    Item_Purchased,
    COUNT(*) AS Purchase_Count
FROM cust_shoping
GROUP BY Item_Purchased
ORDER BY Purchase_Count DESC
LIMIT 10;

/* Customer Segmentation */
/* High Value Customers */
SELECT *
FROM cust_shoping
WHERE Purchase_Amount_USD >
(
    SELECT AVG(Purchase_Amount_USD)
    FROM cust_shoping
);

/* Customer Spending Category */
SELECT
    Customer_ID,
    Purchase_Amount_USD,
    CASE
        WHEN Purchase_Amount_USD >= 80 THEN 'High Spender'
        WHEN Purchase_Amount_USD >= 50 THEN 'Medium Spender'
        ELSE 'Low Spender'
    END AS Customer_Type
FROM cust_shoping;


/* Rank Customers by Spending */
SELECT
    Customer_ID,
    Purchase_Amount_USD,
    RANK() OVER(
        ORDER BY Purchase_Amount_USD DESC
    ) AS Spending_Rank
FROM cust_shoping;

/* Top Customer in Each Category */
WITH RankedCustomers AS
(
    SELECT
        Category,
        Customer_ID,
        Purchase_Amount_USD,
        ROW_NUMBER() OVER(
            PARTITION BY Category
            ORDER BY Purchase_Amount_USD DESC
        ) rn
    FROM cust_shoping
)
SELECT *
FROM RankedCustomers
WHERE rn = 1;


/* Seasonal Revenue Analysis */
SELECT
    Season,
    SUM(Purchase_Amount_USD) AS Revenue
FROM cust_shoping
GROUP BY Season
ORDER BY Revenue DESC;

/* Shipping Preference Analysis */
SELECT
    Shipping_Type,
    COUNT(*) AS Total_Orders
FROM cust_shoping
GROUP BY Shipping_Type
ORDER BY Total_Orders DESC;

/* Business Insights

Which category generates the highest revenue?
Which season drives the most sales?
Are subscribed customers spending more?
Does discount usage increase purchases?
Which payment method is most popular?
What customer age group spends the most?
Which locations contribute the highest revenue? */