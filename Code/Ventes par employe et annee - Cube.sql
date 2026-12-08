-- par employe :
-- | Nom et prenom | Annee | CA	  | NbClients
-- | Dominique     |  2006 | 7886 | 56
-- | Dominique     |  2007 | 8766 | 56
-- | Dominique     |  2008 | 7865 | 56
-- | Salma	       |  2006 | 7868 | 56
-- | Salma	       |  2007 | 8768 | 56
-- | Salma	       |  2008 | 8768 | 56


-- HR.Employes => Nom et prenom 
-- Sales.Orders => Annee de vente + nb clients
-- Sales.OrderDetails => CA 

WITH Etape1 AS (
-- Jointure des données
SELECT CONCAT(HE.lastname,' ',HE.firstname) AS NomPrenom,
		YEAR(SO.orderdate) AS Annee,
		qty*SOD.unitprice Montant,
		SO.custid
FROM HR.Employees HE
		INNER JOIN Sales.Orders SO ON HE.empid=SO.empid
		INNER JOIN Sales.OrderDetails SOD ON SO.orderid=SOD.orderid
)
-- Regroupement et aggrégation
SELECT  NomPrenom,
		Annee,
		SUM(Montant) AS CA,
		COUNT(DISTINCT custid) AS NbClients
 FROM Etape1
GROUP BY NomPrenom,Annee
 -- WITH ROLLUP  -- (Toutconfondu) - (Employe - annee confondue)  - (Employe - annee) 
WITH CUBE -- (Toutconfondu) - (Employe confondu - Annee) (Employe - annee confondue)  - (Employe - annee)
ORDER BY NomPrenom,Annee