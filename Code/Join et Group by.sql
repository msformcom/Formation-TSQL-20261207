-- Nom de categorie - Nom produit - CA généré
-- => Production.Categories
-- => Production.Products
-- => Sales.OrderDetails
-- Avec un Group BY le SELECT ne peut contenir que :
-- 1) Les éléments contenus dans le group by
-- 2) des aggrgations - SUM, COUNT
SELECT PC.categoryname AS Categorie,
		PP.productid AS IdProduit,
		PP.productname AS Produit,
		COUNT(*) AS NbVentes,
		SUM(SOD.qty) AS NbUnitesVendues,
		SUM(SOD.qty * SOD.unitprice) AS CAGenere,
		SUM(SOD.qty * SOD.unitprice) / SUM(SOD.qty) AS PrixVenteMoyen,
		AVG(SOD.unitprice) AS PrixVenteNegocieMoyen,
		PP.Unitprice AS PrixCatalogue
		--SOD.qty* PP.unitprice PrixCatalogue
FROM Sales.OrderDetails SOD 
	INNER JOIN  Production.Products PP ON PP.productid=SOD.productid
	INNER JOIN  Production.Categories PC ON PC.categoryid=PP.categoryid
GROUP BY PC.categoryname, PP.productid, PP.productname, PP.unitprice 
ORDER BY Categorie, Produit