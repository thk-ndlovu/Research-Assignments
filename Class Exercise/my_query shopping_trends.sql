SELECT* FROM workspace.retail.shoping_trends

--QUESTION 1
---Find all records where Size is missing and the purchase_amount is greater than 50. 
---Expected Columns: Customer ID, Size, purchase_amount, Item Purchased

SELECT 
    `Customer ID`, 
    Size, 
    purchase_amount, 
    `Item Purchased`
FROM workspace.retail.shoping_trends
WHERE Size IS NULL
AND purchase_amount > 50

--QUESTION 2
---List the total number of purchases grouped by Season, treating NULL values as 'Unknown Season'. 
---Expected Columns: Season, Total Purchases
SELECT 
    COALESCE(Season, 'Unknown Season') AS Season,
    COUNT(*) AS Total_Purchases
FROM workspace.retail.shoping_trends
GROUP BY 
COALESCE(Season, 'Unknown Season');

--QUESTION 3
---Count how many customers used each Payment Method, treating NULLs as 'Not Provided'.
---Expected Columns: Payment Method, Customer Count

SELECT 
    COALESCE(`Payment Method`, 'Not Provided') AS Payment_Method,
    COUNT(DISTINCT `Customer ID`) AS Customer_Count
FROM workspace.retail.shoping_trends
GROUP BY COALESCE(`Payment Method`, 'Not Provided');

--QUESTION 4
---Show customers where Promo Code Used is NULL and Review Rating is below 3.0.
---Expected Columns: Customer ID, Promo Code Used, Review Rating, Item Purchased

SELECT 
    `Customer ID`, 
    `Promo Code Used`, 
    `Review Rating`, 
    `Item Purchased`
FROM workspace.retail.shoping_trends
WHERE `Promo Code Used` IS NULL
AND `Review Rating` < 3.0;

--QUESTION 5
---Group customers by Shipping Type, and return the average purchase_amount, treating missing values as 0.
---Expected Columns: Shipping Type, Average purchase_amount

SELECT 
    `Shipping Type`, 
    AVG(COALESCE(purchase_amount, 0)) AS Average_purchase_amount
FROM workspace.retail.shoping_trends
GROUP BY `Shipping Type`;

--QUESTION 6
---Display the number of purchases per Location only for those with more than 5 purchases and no NULL Payment Method.
---Expected Columns: Location, Total Purchases

SELECT
    Location,
    COUNT(*) AS TotalPurchases
FROM workspace.retail.shoping_trends
WHERE `Payment Method` IS NOT NULL
GROUP BY Location
HAVING COUNT(*) > 5;

--QUESTION 7
---Create a column Spender Category that classifies customers using CASE:
---'High' if amount > 80, 'Medium' if BETWEEN 50 AND 80, 
---'Low' otherwise. Replace NULLs in purchase_amount with 0.
---Expected Columns: Customer ID, purchase_amount, Spender Category

SELECT
    `Customer ID`,
    COALESCE(purchase_amount, 0) AS purchase_amount,
    CASE
        WHEN COALESCE(purchase_amount, 0) > 80 THEN 'High'
        WHEN COALESCE(purchase_amount, 0) BETWEEN 50 AND 80 THEN 'Medium'
        ELSE 'Low'
        END AS Spender_Category
FROM workspace.retail.shoping_trends;

--QUESTION 8
---Find customers who have no Previous
---Purchases value but whose Color is not NULL
---Expected Columns: Customer ID, Color, Previous Purchases

SELECT
    `Customer ID`,
    Color,
    `Previous Purchases`
FROM workspace.retail.shoping_trends
WHERE(`Previous Purchases` IS NULL OR `Previous Purchases` = 0)
AND Color IS NOT NULL;

--QUESTION 9
---Group records by Frequency of Purchases and show the total amount spent per group, treating NULL frequencies as 'Unknown'.
---Expected Columns: Frequency of Purchases, Total purchase_amount

SELECT
    COALESCE(`Frequency of Purchases`, 'Unknown') AS `Frequency of Purchases`,
    SUM(purchase_amount) AS `Total purchase_amount`
FROM workspace.retail.shoping_trends
GROUP BY COALESCE(`Frequency of Purchases`, 'Unknown');

--QUESTION 10Display a list of all Category values with the number of times each was purchased excluding rows where Categoryis NULL.
---Expected Columns: Category, Total Purchases
SELECT
    Category,
    COUNT(*) AS Total_Purchases
FROM workspace.retail.shoping_trends
WHERE Category IS NOT NULL
GROUP BY Category;

--QUESTION 11
---Return the top
---5 Locations with the highest total purchase_amount, replacing NULLs in amount with 0.
---Expected Columns: Location, Total purchase_amount

SELECT
    Location,
    SUM(COALESCE(purchase_amount, 0)) AS `Total purchase_amount`
FROM workspace.retail.shoping_trends
GROUP BY Location
ORDER BY `Total purchase_amount` DESC
LIMIT 5;

--QUESTION 12
---Group customers by Gender and Size, and count how many entries have a NULL Color.
---Expected Columns: Gender, Size, Null Color Count

SELECT
    Gender,
    Size,
    COUNT(CASE WHEN Color IS NULL THEN 1 END) AS `Null Color Count`
FROM workspace.retail.shoping_trends
GROUP BY
    Gender,
    Size;

--QUESTION 13
---Identify all Item Purchased where more than 3 purchases had NULL Shipping Type. 
---Expected Columns: Item Purchased, NULL Shipping Type Count
SELECT
    `Item Purchased`,
    COUNT(*) AS `NULL Shipping Type Count`
FROM workspace.retail.shoping_trends
WHERE `Shipping Type` IS NULL
GROUP BY `Item Purchased`
HAVING COUNT(*) > 3;

--QUESTION 14
---Show a count of how many customers per Payment Method have NULL Review Rating. ---Expected Columns: Payment Method, Missing Review Rating Count

SELECT
    `Payment Method`,
    COUNT(*) AS `Missing Review Rating Count`
FROM workspace.retail.shoping_trends
WHERE `Review Rating` IS NULL
GROUP BY `Payment Method`;

--QUESTION 15
---Group by Category and return the average Review Rating, replacing NULLs with 0, and filter only where average is greater than 3.5.
---Expected Columns: Category, Average Review Rating

SELECT
    Category,
    AVG(COALESCE(`Review Rating`, 0)) AS `Average Review Rating`
FROM workspace.retail.shoping_trends
GROUP BY Category
HAVING AVG(COALESCE(`Review Rating`, 0)) > 3.5;

--QUESTION 16
---List all Colors that are missing (NULL) in at least 2 rows and the average Age of customers for those rows. 
---Expected Columns: Color, Average Age

SELECT
    'Missing' AS Color,
    AVG(Age) AS `Average Age`
FROM workspace.retail.shoping_trends
WHERE Color IS NULL
GROUP BY Color
HAVING COUNT(*) >= 2;

--QUESTION 17
---Use CASE to create a column Delivery Speed: 'Fast' if Shipping Type is 'Express' or 'Next Day Air', 'Slow' if 'Standard', 'Other' for all else including NULL. Then count how many customers fall into each category. 
---Expected Columns: Delivery Speed, Customer Count

SELECT
    CASE
        WHEN `Shipping Type` IN ('Express', 'Next Day Air') THEN 'Fast'
        WHEN `Shipping Type` = 'Standard' THEN 'Slow'
        ELSE 'Other'
        END AS `Delivery Speed`,
        COUNT(*) AS `Customer Count`
FROM workspace.retail.shoping_trends
GROUP BY `Delivery Speed`;

---QUESTION 18
---Find customers whose purchase_amount is NULL and whose Promo Code Used is 'Yes'. 
---Expected Columns: Customer ID, purchase_amount, Promo Code Used