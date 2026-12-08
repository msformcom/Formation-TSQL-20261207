-- Par Pays, region, ville de livraison => CA sur 2007
-- with rollup
-- with cube => lequel choisir ?
WITH Etape1 AS (
SELECT SO.shipcountry,
		ISNULL(SO.shipregion,'---') AS Shipregion,
		SO.shipcity,
		SOD.qty*SOD.unitprice AS Montant
FROM Sales.Orders SO 
INNER JOIN Sales.OrderDetails SOD ON SOD.orderid=SO.orderid)
SELECT shipcountry,Shipregion,shipcity,
		SUM(Montant) AS CA
FROM Etape1
GROUP BY shipcountry,Shipregion,shipcity
WITH ROLLUP