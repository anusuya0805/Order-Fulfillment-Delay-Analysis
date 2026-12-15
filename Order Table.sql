CREATE TABLE Shipment(
ShipmentID INT PRIMARY KEY,
OrderID INT,
CarrierName VARCHAR(100),
DispatchDate DATE,
ShipmentStatus VARCHAR(50),
FOREIGN KEY (OrderID)
REFERENCES Orders(OrderID)
);