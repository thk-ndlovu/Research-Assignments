SELECT*
FROM workspace.trends.consumers
LIMIT 5;

---Find all records where Size is missing and the purchase_amount is greater than 50. Expected Columns: Customer ID, Size, purchase_amount, Item Purchased

SELECT 
    `Customer ID`,
    size,
    purchase_amount,
    `Item Purchased`
FROM workspace.trends.consumers
WHERE size IS NULL
AND purchase_amount > 50;

----List the total number of purchases grouped by Season, treating NULL values as 'Unknown Season'. Expected Columns: Season, Total Purchases
SELECT 
    COALESCE(season, 'Unknown Season') AS season,
    COUNT(*) AS total_purchases
FROM workspace.trends.consumers
GROUP BY COALESCE(season, 'Unknown Season');

----Count how many customers used each Payment Method, treating NULLs as 'Not Provided'. Expected Columns: Payment Method, Customer Count

SELECT 
    COALESCE(`Payment Method`, 'Not Provided') AS payment_method,
    COUNT(*) AS customer_count
FROM workspace.trends.consumers
GROUP BY COALESCE(`Payment Method`, 'Not Provided');

-----Show customers where Promo Code Used is NULL and Review Rating is below 3.0. Expected Columns: Customer ID, Promo Code Used, Review Rating, Item Purchased
SELECT 
    `Customer ID`,
    `Promo Code Used`,
    `Review Rating`,
    `Item Purchased`
FROM workspace.trends.consumers
WHERE `Promo Code Used` IS NULL
  AND `Review Rating` < 3.0;

Group customers by Shipping Type, and return the average purchase_amount, treating missing values as 0. Expected Columns: Shipping Type, Average purchase_amount

SELECT 
    `Shipping Type`,
    AVG(COALESCE(purchase_amount, 0)) AS average_purchase_amount
FROM workspace.trends.consumers
GROUP BY `Shipping Type`;

----Display the number of purchases per Location only for those with more than 5 purchases and no NULL Payment Method. Expected Columns: Location, Total Purchases
SELECT 
    location,
    COUNT(*) AS total_purchases
FROM workspace.trends.consumers
WHERE payment_method IS NOT NULL
GROUP BY location
HAVING COUNT(*) > 5;

-----Create a column Spender Category that classifies customers using CASE: 'High' if amount > 80, 'Medium' if BETWEEN 50 AND 80, 'Low' otherwise. Replace NULLs in purchase_amount with 0.

SELECT
    `Customer ID`,
    COALESCE(purchase_amount, 0) AS purchase_amount,
    CASE 
        WHEN COALESCE(purchase_amount, 0) > 80 THEN 'High'
        WHEN COALESCE(purchase_amount, 0) BETWEEN 50 AND 80 THEN 'Medium'
        ELSE 'Low'
    END AS spender_category
FROM workspace.trends.consumers;

----Find customers who have no Previous Purchases value but whose Color is not NULL. Expected Columns: Customer ID, Color, Previous Purchases

SELECT
    `Customer ID`,
    `Color`,
    `Previous Purchases`
FROM workspace.trends.consumers
WHERE `Previous Purchases` IS NULL
  AND `Color` IS NOT NULL;


----Group records by Frequency of Purchases and show the total amount spent per group, treating NULL frequencies as 'Unknown'. Expected Columns: Frequency of Purchases, Total purchase_amount

SELECT
    COALESCE(`Frequency of Purchases`, 'Unknown') AS frequency_of_purchases,
    SUM(purchase_amount) AS total_purchase_amount
FROM workspace.trends.consumers
GROUP BY COALESCE(`Frequency of Purchases`, 'Unknown');

----Display a list of all Category values with the number of times each was purchased, excluding rows where Categoryis NULL. Expected Columns: Category, Total Purchases

SELECT
    category,
    COUNT(*) AS total_purchases
FROM workspace.trends.consumers
WHERE category IS NOT NULL
GROUP BY category;

----Return the top 5 Locations with the highest total purchase_amount, replacing NULLs in amount with 0.
SELECT
    location,
    SUM(COALESCE(purchase_amount, 0)) AS total_purchase_amount
FROM workspace.trends.consumers
GROUP BY location
ORDER BY total_purchase_amount DESC
LIMIT 5;

----Group customers by Gender and Size, and count how many entries have a NULL Color. Expected Columns: Gender, Size, Null Color Count
SELECT
    gender,
    size,
    COUNT(*) AS null_color_count
FROM workspace.trends.consumers
WHERE color IS NULL
GROUP BY gender, size;

----Identify all Item Purchased where more than 3 purchases had NULL Shipping Type. Expected Columns: Item Purchased, NULL Shipping Type Count
SELECT
    `Item Purchased`,
    COUNT(*) AS null_shipping_type_count
FROM workspace.trends.consumers
WHERE `Shipping Type` IS NULL
GROUP BY `Item Purchased`
HAVING COUNT(*) > 3;

----Show a count of how many customers per Payment Method have NULL Review Rating. Expected Columns: Payment Method, Missing Review Rating Count
SELECT
    COALESCE(`Payment Method`, 'Not Provided') AS payment_method,
    COUNT(*) AS missing_review_rating_count
FROM workspace.trends.consumers
WHERE `Review Rating` IS NULL
GROUP BY COALESCE(`Payment Method`, 'Not Provided');

-----Group by Category and return the average Review Rating, replacing NULLs with 0, and filter only where average is greater than 3.5. Expected Columns: Category, Average Review Rating

SELECT
    category,
    AVG(COALESCE(`Review Rating`, 0)) AS average_review_rating
FROM workspace.trends.consumers
GROUP BY category
HAVING AVG(COALESCE(`Review Rating`, 0)) > 3.5;


-----List all Colors that are missing (NULL) in at least 2 rows and the average Age of customers for those rows. Expected Columns: Color, Average Age

SELECT
    color,
    AVG(age) AS average_age
FROM workspace.trends.consumers
WHERE color IS NULL
GROUP BY color
HAVING COUNT(*) >= 2;


------Use CASE to create a column Delivery Speed: 'Fast' if Shipping Type is 'Express' or 'Next Day Air', 'Slow' if 'Standard', 'Other' for all else including NULL. Then count how many customers fall into each category. Expected Columns: Delivery Speed, Customer Count

SELECT
    CASE
        WHEN `Shipping Type` IN ('Express', 'Next Day Air') THEN 'Fast'
        WHEN `Shipping Type` = 'Standard' THEN 'Slow'
        ELSE 'Other'
    END AS delivery_speed,
    COUNT(*) AS customer_count
FROM workspace.trends.consumers
GROUP BY 
    CASE
        WHEN `Shipping Type` IN ('Express', 'Next Day Air') THEN 'Fast'
        WHEN `Shipping Type` = 'Standard' THEN 'Slow'
        ELSE 'Other'
    END;


    ------Find customers whose purchase_amount is NULL and whose Promo Code Used is 'Yes'. Expected Columns: Customer ID, purchase_amount, Promo Code Used
    SELECT
    `Customer ID`,
    purchase_amount,
    `Promo Code Used`
FROM workspace.trends.consumers
WHERE purchase_amount IS NULL
  AND `Promo Code Used` = 'Yes';

  -----Group by Location and show the maximum Previous Purchases, replacing NULLs with 0, only where the average rating is above 4.0. Expected Columns: Location, Max Previous Purchases, Average Review Rating
  SELECT
    location,
    MAX(COALESCE(`Previous Purchases`, 0)) AS max_previous_purchases,
    AVG(`Review Rating`) AS average_review_rating
FROM workspace.trends.consumers
GROUP BY location
HAVING AVG(`Review Rating`) > 4.0;

--------Show customers who have a NULL Shipping Type but made a purchase in the range of 30 to 70 USD. Expected Columns: Customer ID, Shipping Type, purchase_amount, Item Purchased

SELECT
    `Customer ID`,
    `Shipping Type`,
    purchase_amount,
    `Item Purchased`
FROM workspace.trends.consumers
WHERE `Shipping Type` IS NULL
  AND purchase_amount BETWEEN 30 AND 70;
