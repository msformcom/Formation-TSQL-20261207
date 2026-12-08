WITH Annees AS	(   -- Selection des années interessantes  2006,2007,2008
					SELECT n AS Annee
					FROM dbo.nums WHERE n BETWEEN 2006 AND 2008
				),
Mois AS			(	-- Les mois de 1 à 12
					SELECT n AS Mois
					FROM dbo.nums WHERE n BETWEEN 1 AND 12
				),
AM AS			(
					-- Composition des années et des mois
					SELECT * FROM Annees CROSS JOIN Mois
				),
Ventes AS		(
					SELECT	DATEPART(year, SO.orderdate) AS Annee,
							DATEPART(month, SO.orderdate) AS Mois,
							qty * unitprice AS Montant 

					 FROM Sales.Orders SO 
					INNER JOIN Sales.OrderDetails SOD ON SOD.orderid=SO.orderid
					WHERE SO.empid= 5
				),
VGroup AS       (
				SELECT  Annee,Mois, SUM(Montant) AS CA FROM Ventes
				GROUP BY Annee,Mois
)
SELECT AM.Annee,
		AM.Mois,
		ISNULL(VG.CA,0)

FROM AM LEFT JOIN VGroup VG ON AM.Annee=VG.Annee AND AM.Mois=VG.Mois
ORDER BY AM.Annee,AM.Mois