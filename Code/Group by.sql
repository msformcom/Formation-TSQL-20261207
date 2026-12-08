-- Je veux par employé
-- id employe, nombre de commandes qu'il a pris et le nombre de clients différents à qui il a eu à faire
SELECT empid AS Empid,
	 COUNT(*) AS NbCommandes,
	 COUNT(DISTINCT custid) NBClients
FROM Sales.Orders
GROUP BY Empid


-- Pour chaque pays de livraison
-- Le nombre de commandes
-- le délai min, max et moyen de livraison
-- en 2007 (date de commande)

SELECT shipcountry,
	 COUNT(*) AS NbCommandes,
	 MIN( DATEDIFF(day,shippeddate,requireddate)) AS MinJourLivraison,
	  AVG( DATEDIFF(day,shippeddate,requireddate)) AS MoyJourLivraison,
	    MAX( DATEDIFF(day,shippeddate,requireddate)) AS MaxJourLivraison
FROM Sales.Orders
WHERE DATEPART(year,orderdate)=2007
GROUP BY shipcountry


-- Par produit, la moyenne du prix de vente, la qte totale vendue, le nombre de commandes le CA généré

-- Vente1 1000 Vélos		à 150 => 150000
-- vente2 1 Vélo			à 300 => 300
--                                    150300 / 1001
-- Moyenne du prix de vente 225€
-- Moyenne 

SELECT productid, 
		SUM(qty) AS Qty,
		SUM(qty*unitprice) AS CAGenere,
		AVG(unitprice) AS MoyennePrixDeVenteNegocie,
		SUM(qty*unitprice)/SUM(qty) AS moyennePrixVente

FROM SAles.OrderDetails
GROUP BY productid