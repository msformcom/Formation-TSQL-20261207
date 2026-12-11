-- Par mois le CA réalisé pour un employé donné (de 2006 à 2008) tous les mois
DECLARE @EmployeId INT =4

-- WITH 
-- 1) Jointure + Group BY => | Annee | Mois | CA | => Data Attention résultats uniquement présent pour les mois travaillés
-- 2) Créer une sélection des annees => | Annnee  | => 2006,2007,2008
-- 3) Créer une selection des Mois |Mois | => 1 ,2,..., 12
-- 4) Créer une sélection AnneeMois => Annee CROSS JOIN Mois | Annee | Mois |
-- 5) Jointure entre AnneeMois et Data

;WITH Data AS (
	SELECT YEAR(SO.orderdate) AS Annee,
			MONTH(SO.orderdate) AS Mois,
			SUM(SOD.qty*SOD.unitprice) AS CA
	 FROM Sales.OrderDetails SOD 
	INNER JOIN Sales.Orders SO ON SOD.orderid=SO.OrderId
	WHERE SO.empid=5
	GROUP BY YEAR(SO.orderdate),MONTH(SO.orderdate) 
),
Annees AS (
	SELECT * FROM (VALUES (2006),(2007),(2008)) AS T(annee)
),
Mois AS (
	SELECT n AS Mois FROM dbo.nums WHERE n BETWEEN 1 AND 12
),
AnneesMois AS (
	SELECT * FROM Annees CROSS JOIN Mois
),
ResultData AS (
	SELECT AM.*, ISNULL(D.CA,0) CA FROM AnneesMois AM LEFT JOIN Data D ON AM.Mois=D.mois AND AM.annee=D.Annee
)
SELECT * ,
	RANK() OVER(ORDER BY CA Desc) AS RankCA, -- Classement des lignes par CA Décroissant
	RANK() OVER(PARTITION BY Annee ORDER BY CA Desc ) AS RankCAParAN, -- Classement des lignes par CA Décroissant pour l'annee
	CA/SUM(CA) OVER(PARTITION BY Annee) AS PercentCAAnnee,
	CA-LAG(CA) OVER (ORDER BY Annee,mois) AS DiffCaMoisPrecedent,
	CA- LAG(CA,12) OVER (ORDER BY Annee,mois) AS DiifCaMemeMoisUnAnAvant,
	SUM(CA) OVER(PARTITION BY Annee ORDER BY Mois ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)  AS CumulCAPourAnnee,
	CA-AVG(CA) OVER(ORDER BY Annee, Mois ROWS BETWEEN 3 PRECEDING AND 1 PRECEDING) AS DiffMoyGlissante3Mois
FROM ResultData
ORDER BY Annee,Mois  -- Classement affichage