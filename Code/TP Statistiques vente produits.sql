-- Par categorie (nom) et produit (nom) les données de vente :
-- Nombre de clients
-- nombre de pays de livraison
-- qty vendue
-- ca generé
-- Moyenne prix vente


-- le pourcentage moyen de reduction du prix catalogue => Prix de vente

-- Production.categories => Nom catégorie
-- Production.Products => Nom produit unitprice
-- Sales.OrderDetails => Qty , Unitprice => CA
-- Sales.Orders
WITH Etape1 AS (
SELECT PC.categoryname,
		ISNULL(PP.productname, '---') AS ProductName,
		PP.unitprice,
		COUNT(DISTINCT SO.custid) NbCustomers,
		COUNT(DISTINCT SO.shipcountry) NbCountry,
		ISNULL(SUM(SOD.qty),0) AS TotalQty,
		ISNULL(SUM(SOD.qty * SOD.unitprice),0) CA
		
FROM [Sales].[Orders] SO
	INNER JOIN [Sales].[OrderDetails] SOD ON SO.orderid=SOD.orderid
	RIGHT  JOIN [Production].[Products] PP ON PP.productid=SOD.productid
	RIGHT JOIN [Production].[Categories] PC ON PC.categoryid=PP.categoryid
GROUP BY PC.categoryname,PP.productname, PP.unitprice
)
SELECT *, 
	IIF(TotalQty!=0,	CA/TotalQty, NULL) AS MoyennePrixVente,
	1-IIF(TotalQty!=0,	CA/TotalQty, NULL) /unitprice AS PercentReduc
	 FROM Etape1