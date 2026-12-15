SELECT
s.CarrierName,
AVG(
d.ActualDeliveryDate -
d.ExpectedDeliveryDate
) AS AverageDelay
FROM Shipment s
JOIN Delivery d
ON s.OrderID = d.OrderID
GROUP BY s.CarrierName
ORDER BY AverageDelay DESC;