USE IndexDemo
GO
SET NOCOUNT ON;

DECLARE @i INT = 0;

WHILE @i < 10000000
BEGIN
    INSERT INTO Orders (CustomerId, Status, OrderDate, Amount)
    VALUES (
        ABS(CHECKSUM(NEWID())) % 50000,              
        CASE WHEN @i % 10 = 0 THEN 'CANCELLED'       
             WHEN @i % 5 = 0 THEN 'PENDING'
             ELSE 'ACTIVE' END,
        DATEADD(DAY, -(@i % 365), GETDATE()),
        ABS(CHECKSUM(NEWID())) % 10000 / 10.0
    );

    SET @i += 1;
END
GO
