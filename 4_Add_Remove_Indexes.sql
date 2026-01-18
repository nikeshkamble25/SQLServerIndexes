USE IndexDemo
GO
CREATE INDEX IX_Orders_Status ON Orders(Status);
CREATE INDEX IX_Orders_OrderDate ON Orders(OrderDate);
CREATE INDEX IX_Orders_CustomerId ON Orders(CustomerId);
CREATE INDEX IX_Orders_Status_OrderDate ON Orders(Status, OrderDate);
GO


DROP INDEX IX_Orders_Status ON Orders;
DROP INDEX IX_Orders_OrderDate ON Orders;
DROP INDEX IX_Orders_CustomerId ON Orders;
DROP INDEX IX_Orders_Status_OrderDate ON Orders;
GO
