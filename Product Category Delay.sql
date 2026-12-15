SELECT
p.ProductCategory,
AVG(
d.ActualDeliveryDate -
d.ExpectedDeliveryDate
) AS AverageDelay
FROM Orders o
JOIN Product p
ON o.ProductID = p.ProductID
JOIN Delivery d
ON o.OrderID = d.OrderID
GROUP BY p.ProductCategory
ORDER BY AverageDelay DESC;