CREATE TABLE Delivery(
DeliveryID INT PRIMARY KEY,
OrderID INT,
ExpectedDeliveryDate DATE,
ActualDeliveryDate DATE,
DeliveryStatus VARCHAR(50),
FOREIGN KEY (OrderID)
REFERENCES Orders(OrderID)
);