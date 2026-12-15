SELECT
o.Region,
AVG(
d.ActualDeliveryDate -
d.ExpectedDeliveryDate
) AS AverageDelay
FROM Orders o
JOIN Delivery d
ON o.OrderID = d.OrderID
GROUP BY o.Region
ORDER BY AverageDelay DESC;