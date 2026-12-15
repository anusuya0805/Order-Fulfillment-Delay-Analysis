SELECT
COUNT(o.OrderID) AS TotalOrders,

SUM(
CASE
WHEN d.ActualDeliveryDate >
d.ExpectedDeliveryDate
THEN 1
ELSE 0
END
) AS DelayedOrders,

AVG(
d.ActualDeliveryDate -
d.ExpectedDeliveryDate
) AS AverageDelay

FROM Orders o
JOIN Delivery d
ON o.OrderID = d.OrderID;