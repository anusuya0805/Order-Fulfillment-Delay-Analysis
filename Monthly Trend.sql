SELECT
EXTRACT(MONTH FROM o.OrderDate) AS Month,
AVG(
d.ActualDeliveryDate -
d.ExpectedDeliveryDate
) AS AverageDelay
FROM Orders o
JOIN Delivery d
ON o.OrderID = d.OrderID
GROUP BY Month
ORDER BY Month;