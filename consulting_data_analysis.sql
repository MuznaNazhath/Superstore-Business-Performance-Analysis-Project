
SELECT *
FROM orders;

-- Executive KPIs
SELECT
    SUM(Sales) AS TotalRevenue,
    SUM(Profit) AS TotalProfit,
    COUNT(DISTINCT [Order ID]) AS TotalOrders,
    COUNT(DISTINCT [Customer ID]) AS ActiveCustomers
FROM orders;

-- Revenue & Profit by Segment
-- Identify underperforming segments.

SELECT
    c.Segment,
    SUM(o.Sales) AS Revenue,
    SUM(o.Profit) AS Profit
FROM orders o
JOIN customers c ON o.[Customer ID] = c.[Customer ID]
GROUP BY c.Segment
ORDER BY Profit DESC;


SELECT *
FROM orders;

SELECT *
FROM customers;

SELECT *
FROM products;

-- Category & Sub-Category Profitability
-- Highlights loss-making categories.

SELECT
    p.Category,
    p.[Sub-Category],
    SUM(o.Sales) AS Revenue,
    SUM(o.Profit) AS Profit
FROM orders o
JOIN products p ON o.[Product ID] = p.[Product ID]
GROUP BY p.Category, p.[Sub-Category]
ORDER BY Profit ASC;

-- Monthly Sales Trend

SELECT
    OrderMonth,
    SUM(Sales) AS MonthlyRevenue
FROM orders
GROUP BY OrderMonth
ORDER BY OrderMonth;

-- Discount Impact Analysis

SELECT
    Discount,
    COUNT([Order ID]) AS Orders,
    SUM(Sales) AS Revenue,
    SUM(Profit) AS Profit
FROM orders
GROUP BY Discount
ORDER BY Discount;

-- Shipping Performance

SELECT
    [Ship Mode],
    AVG(ShippingDays) AS AvgShippingDays,
    SUM(Profit) AS Profit
FROM orders
GROUP BY [Ship Mode]
ORDER BY AvgShippingDays;

-- Top 10 Customers by Revenue

SELECT TOP 10
    c.[Customer Name],
    SUM(o.Sales) AS Revenue,
    SUM(o.Profit) AS Profit
FROM orders o
JOIN customers c ON o.[Customer ID] = c.[Customer ID]
GROUP BY c.[Customer Name]
ORDER BY Revenue DESC;

-- Loss-Making Products

SELECT TOP 10
    p.[Product Name],
    SUM(o.Profit) AS TotalLoss
FROM orders o
JOIN products p ON o.[Product ID] = p.[Product ID]
GROUP BY p.[Product Name]
HAVING SUM(o.Profit) < 0
ORDER BY TotalLoss;

-- State-Level Performance

SELECT
    c.[State],
    SUM(o.Sales) AS Revenue,
    SUM(o.Profit) AS Profit
FROM orders o
JOIN customers c ON o.[Customer ID] = c.[Customer ID]
GROUP BY c.[State]
ORDER BY Profit desc;



