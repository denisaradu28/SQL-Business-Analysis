-- Question 1: What is the monthly revenue?
-- Calculate total revenue and number of orders for each month.

SELECT
    strftime('%Y-%m', InvoiceDate) AS Month,
    COUNT(InvoiceId) AS TotalOrders,
    ROUND(SUM(Total), 2) AS Revenue
FROM Invoice
GROUP BY strftime('%Y-%m', InvoiceDate)
ORDER BY Month;


-- Question 2: Who are the top 10 customers by total spending?
-- Identify the most valuable customers based on invoice revenue.

SELECT
    c.CustomerId,
    c.FirstName || ' ' || c.LastName AS CustomerName,
    COUNT(i.InvoiceId) AS TotalOrders,
    ROUND(SUM(i.Total), 2) AS TotalSpent
FROM Customer c
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY c.CustomerId, c.FirstName, c.LastName
ORDER BY TotalSpent DESC
LIMIT 10;

-- Question 3: Which customers are at risk of churn?
-- Identify customers who have not purchased in over 180 days.

WITH ReferenceDate AS (
    SELECT MAX(InvoiceDate) AS LatestDate
    FROM Invoice
),
CustomerActivity AS (
    SELECT
        c.CustomerId,
        c.FirstName || ' ' || c.LastName AS CustomerName,
        MAX(i.InvoiceDate) AS LastPurchase
    FROM Customer c
    JOIN Invoice i ON c.CustomerId = i.CustomerId
    GROUP BY c.CustomerId, c.FirstName, c.LastName
)
SELECT
    CustomerId,
    CustomerName,
    DATE(LastPurchase) AS LastPurchaseDate,
    CAST(
        julianday(LatestDate) - julianday(LastPurchase)
        AS INTEGER
    ) AS DaysInactive
FROM CustomerActivity
CROSS JOIN ReferenceDate
WHERE julianday(LatestDate) - julianday(LastPurchase) > 180
ORDER BY DaysInactive DESC;

-- Question 4: Which countries generate the most revenue?
-- Identify the most profitable markets by sales revenue.

SELECT
    BillingCountry AS Country,
    COUNT(InvoiceId) AS TotalOrders,
    ROUND(SUM(Total), 2) AS Revenue
FROM Invoice
GROUP BY BillingCountry
ORDER BY Revenue DESC;

-- Question 5: What are the best-selling products?
-- Rank tracks by the number of units sold.

SELECT
    t.TrackId,
    t.Name AS TrackName,
    SUM(il.Quantity) AS UnitsSold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Revenue
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
GROUP BY t.TrackId, t.Name
ORDER BY UnitsSold DESC, Revenue DESC, t.TrackId
LIMIT 10;

-- Question 6: What is the average order value?
-- Calculate the average amount spent per invoice.

SELECT
    COUNT(InvoiceId) AS TotalOrders,
    ROUND(SUM(Total), 2) AS TotalRevenue,
    ROUND(AVG(Total), 2) AS AverageOrderValue
FROM Invoice;

-- Question 7: Which product categories generate the most revenue?
-- Compare sales performance across music genres.

SELECT
    g.Name AS Genre,
    SUM(il.Quantity) AS UnitsSold,
    ROUND(SUM(il.UnitPrice * il.Quantity), 2) AS Revenue
FROM InvoiceLine il
JOIN Track t ON il.TrackId = t.TrackId
JOIN Genre g ON t.GenreId = g.GenreId
GROUP BY g.GenreId, g.Name
ORDER BY Revenue DESC;

-- Question 8: What percentage of customers are repeat buyers?
-- Calculate the percentage of purchasing customers
-- who have placed more than one order.

WITH CustomerOrders AS (
    SELECT
        CustomerId,
        COUNT(InvoiceId) AS TotalOrders
    FROM Invoice
    GROUP BY CustomerId
)
SELECT
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN TotalOrders > 1 THEN 1 ELSE 0 END)
        AS RepeatCustomers,
    ROUND(
        100.0 * SUM(CASE WHEN TotalOrders > 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS RepeatCustomerPercentage
FROM CustomerOrders;

-- Question 9: Which sales representatives generate the most revenue?
-- Compare revenue associated with each representative's customers.

SELECT
    e.EmployeeId,
    e.FirstName || ' ' || e.LastName AS EmployeeName,
    COUNT(DISTINCT c.CustomerId) AS TotalCustomers,
    COUNT(i.InvoiceId) AS TotalOrders,
    ROUND(SUM(i.Total), 2) AS Revenue
FROM Employee e
JOIN Customer c ON e.EmployeeId = c.SupportRepId
JOIN Invoice i ON c.CustomerId = i.CustomerId
GROUP BY e.EmployeeId, e.FirstName, e.LastName
ORDER BY Revenue DESC;

-- Question 10: What is the month-over-month revenue growth?
-- Compare monthly revenue with the previous recorded month.

WITH MonthlyRevenue AS (
    SELECT
        strftime('%Y-%m', InvoiceDate) AS Month,
        SUM(Total) AS Revenue
    FROM Invoice
    GROUP BY strftime('%Y-%m', InvoiceDate)
),
RevenueComparison AS (
    SELECT
        Month,
        Revenue,
        LAG(Revenue) OVER (ORDER BY Month) AS PreviousRevenue
    FROM MonthlyRevenue
)
SELECT
    Month,
    ROUND(Revenue, 2) AS Revenue,
    ROUND(PreviousRevenue, 2) AS PreviousMonthRevenue,
    ROUND(
        (Revenue - PreviousRevenue) * 100.0
        / NULLIF(PreviousRevenue, 0), 2
    ) AS GrowthPercentage
FROM RevenueComparison
ORDER BY Month;