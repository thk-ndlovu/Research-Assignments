SELECT * FROM workspace.tradehub.customer
LIMIT 5;
SELECT * FROM workspace.tradehub.orders
LIMIT 5;
SELECT* FROM workspace.tradehub.products
LIMIT 5;

--QUESTION 1
---INNER JOIN: Orders with Customer and Product Names Question:
---List all orders along with the customer name and product name.
---Expected Output Columns:
---OrderID, OrderDate, CustomerName, ProductName, Quantity

SELECT 
    o.OrderID,
    o.OrderDate,
    c.CustomerName,
    p.ProductName,
    o.Quantity
FROM workspace.tradehub.orders o
INNER JOIN workspace.tradehub.customer c ON o.CustomerID = c.CustomerID
INNER JOIN workspace.tradehub.products p ON o.ProductID = p.ProductID
LIMIT 2;

--QUESTION 2
---INNER JOIN: Customers Who Placed Orders Question:
---Which customers have placed at least one order?
---Expected Output Columns:
---CustomerID, CustomerName, Country, OrderID, OrderDate

SELECT 
    c.CustomerID,
    c.CustomerName,
    c.Country,
    o.OrderID,
    o.OrderDate
FROM workspace.tradehub.customer c
INNER JOIN workspace.tradehub.orders o ON c.CustomerID = o.CustomerID
LIMIT 2;

--QUESTION 3
---LEFT JOIN: All Customers and Their Orders Question:
---List all customers and any orders they might have placed. Include customers who have not placed any orders.
---Expected Output Columns:
---CustomerID, CustomerName, Country, OrderID, OrderDate, ProductID, Quantity

SELECT 
c.CustomerID,
c.CustomerName,
c.Country,
o.OrderID,
o.OrderDate,
o.ProductID,
o.Quantity
FROM workspace.tradehub.customer c
LEFT JOIN workspace.tradehub.orders o ON c.CustomerID = o.CustomerID
LIMIT 2;

--QUESTION 4
---LEFT JOIN: Product Order Count Question:
---List all products and how many times each was ordered (if any).
---Expected Output Columns:
---ProductID, ProductName, TotalOrders
---(TotalOrders is the count of how many times the product appears in orders)

SELECT 
    p.ProductID,
    p.ProductName,
    COUNT(o.OrderID) AS TotalOrders
FROM workspace.tradehub.products p
LEFT JOIN workspace.tradehub.orders o ON p.ProductID = o.ProductID
GROUP BY 
    p.ProductID, 
    p.ProductName
ORDER BY 
    TotalOrders DESC
  LIMIT 5;


  --QUESTION 5	
  ---RIGHT JOIN: Orders with Product Info (Include Products Not Ordered) Question:
---Find all orders along with product details, including any products that might not have been ordered.
---Expected Output Columns:
---OrderID, OrderDate, ProductID, ProductName, Price, Quantity

SELECT 
    o.OrderID,
    o.OrderDate,
    p.ProductID,
    p.ProductName,
    p.Price,
    o.Quantity
FROM workspace.tradehub.orders o
RIGHT JOIN workspace.tradehub.products p ON o.ProductID = p.ProductID
LIMIT 2;

--QUESTION 6
---RIGHT JOIN: Customer Info with Orders (Include All Customers) Question:
---Which customers have made orders, and include customers even if they have never placed an order.
---Expected Output Columns:
---CustomerID, CustomerName, Country, OrderID, OrderDate, ProductID, Quantity

SELECT
    o.customerid,
    c.customername,
    c.country,
    o.orderid,
    o.orderdate,
    o.productid,
    o.quantity
FROM workspace.tradehub.customer c
RIGHT JOIN workspace.tradehub.orders o ON c.customerid = o.customerid
LIMIT 2;

--QUESTION 7
---FULL OUTER JOIN: All Customers and All Orders
---List all customers and orders, showing NULLs where customers have not ordered or where orders have no customer info.
---Expected Output Columns:
---CustomerID, CustomerName, Country, OrderID, OrderDate, ProductID, Quantity

SELECT
    o.customerid,
    c.customername,
    c.country,
    o.orderid,
    o.orderdate,
    o.productid,
    o.quantity
FROM workspace.tradehub.customer c
FULL OUTER JOIN workspace.tradehub.orders o ON c.customerid = o.customerid
LIMIT 2;

--QUESTION 8 
---FULL OUTER JOIN: All Products and Orders Question:
---List all products and orders, showing NULLs where products were never ordered or orders are missing product info.
---Expected Output Columns:
---ProductID, ProductName, Price, OrderID

SELECT
    p.productid,
    p.productname,
    p.price,
    o.orderid
FROM workspace.tradehub.products p
FULL OUTER JOIN workspace.tradehub.orders o ON p.productid = o.productid
LIMIT 2;

