-- Par annee, trimestre et mois le CA pour l'employe 1
-- Déclarer une variable @EmployeID de type entier

DECLARE @EmployeID INT =5 -- Id de l'employé pour cette requete

-- Texte de la requète en tenant compte de @EmployeId
;WITH Ventes AS (
SELECT	DATEPART(year, SO.orderdate) AS Annee,
		DATEPART(month, SO.orderdate) AS Mois,
		qty * unitprice AS Montant 

 FROM Sales.Orders SO 
INNER JOIN Sales.OrderDetails SOD ON SOD.orderid=SO.orderid
WHERE SO.empid= @EmployeID
)
SELECT Annee,Mois, SUM(montant) AS CA FROM Ventes
GROUP BY Annee,Mois
ORDER BY Annee,Mois