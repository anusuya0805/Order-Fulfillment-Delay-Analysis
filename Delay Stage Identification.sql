SELECT o.OrderID,
(o.ProcessingDate - o.OrderDate) AS ProcessingDays,
(s.DispatchDate - o.ProcessingDate) AS ShipmentDays,
(d.ActualDeliveryDate - s.DispatchDate) AS DeliveryDays
FROM Orders o
JOIN Shipment s
ON o.OrderID = s.OrderID
JOIN Delivery d
ON o.OrderID = d.OrderID;