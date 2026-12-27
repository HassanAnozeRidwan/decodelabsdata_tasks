SELECT TOP 10 * FROM orders;
SELECT Product,
       COUNT(*) AS TotalOrders,
       SUM(TotalPrice) AS Revenue,
       AVG(TotalPrice) AS AvgOrderValue
FROM orders
WHERE OrderStatus = 'Delivered'
GROUP BY Product
ORDER BY Revenue DESC;
-- Share of orders by status
SELECT OrderStatus,
       COUNT(*) AS TotalOrders,
       CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS decimal(5,2)) AS Percentage
FROM orders
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;
-- Referral sources with over 230 orders
SELECT ReferralSource,
       COUNT(*) AS TotalOrders,
       SUM(TotalPrice) AS OrderValue
FROM orders
GROUP BY ReferralSource
HAVING COUNT(*) > 230
ORDER BY OrderValue DESC;