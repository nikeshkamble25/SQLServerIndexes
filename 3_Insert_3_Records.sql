USE IndexDemo
GO
SET STATISTICS IO ON;
SET STATISTICS TIME ON;

INSERT INTO Orders (CustomerId, Status, OrderDate, Amount)
VALUES (12358, 'ACTIVE', GETDATE(), 999.99);

INSERT INTO Orders (CustomerId, Status, OrderDate, Amount)
VALUES (12357, 'ACTIVE', GETDATE(), 999.99);

INSERT INTO Orders (CustomerId, Status, OrderDate, Amount)
VALUES (12356, 'ACTIVE', GETDATE(), 999.99);