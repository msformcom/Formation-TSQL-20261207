-- le nb commandes realisé par employe
WITH DataVentes AS (
SELECT empid, 
		COUNT(*) AS nbCommandes
FROM Sales.Orders SO
GROUP BY empid)
SELECT *,
	RANK() OVER(ORDER BY nbCommandes DESC) AS RANKCommandes,
	SUM(nbCommandes) OVER () as TotalCommandes,
	CAST(nbCommandes as DECIMAL)/(SUM(nbCommandes) OVER ()) AS PERCENTNbCommandes
 FROM DataVentes
 ORDER BY empid


