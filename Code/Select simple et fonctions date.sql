USE TSQL -- Change de contecte de BDD -- Bonne pratique de début de requète

GO -- Exécute les lignes qui précèdent avant d'analyser la suite (permet d'éviter de détecter faussement des requètes incorrectes)

--      Expression calculée         Alias
SELECT	1							AS Col1,
		2+2							AS 'COL 2',
		5+2							AS [Col 3]

-- Fonctions :
-- YEAR(date) UPPER(chaine) LOWER(chaine)
-- Ajouter : annee de naissance et NomPrenom en majuscules

SELECT CONCAT(1,'T','t')
SELECT	productname		AS 'Nom produit',
		unitprice *1.1 		AS 'Prix_Unitaire_Avec_Marge',
		unitprice as 'prix unitaire',
		'€' AS 'Monnaie'
FROM Production.Products
ORDER BY 'prix unitaire'

-- La liste des employés
-- | NomPrenom | AdresseComplete (adresse,ville,cp,country) | DateEmploi
-- nombre d'années de service,nombre d'annees avant la retraite à 60 ans pour chaque employe
SELECT TOP 10
	UPPER(CONCAT(lastname,' ' ,firstname)) AS NomPrenom,
	CONCAT(address,' ' ,city,' ',postalcode,' ',country) AS AdresseComplete,
	CAST(hiredate AS DATE) AS DateEmploi, -- effacer la composant horaire de la selection (DATETIME vs DATE)
	DATEPART(year,birthdate) AS AnneeNaissance,
	DATEDIFF(year,Hiredate,GETDATE()) AS NbAnneesService,
	DATEDIFF(year,GETDATE(),DATEADD(year,birthdate,60)) AS NbAnneesAvantRetraite60
FROM HR.Employees

SELECT GETDATE(), LEN('Toto'), SUBSTRING('Le chien aime les os',4,5)

SELECT CHARINDEX('sol', 'apprendre le sql');



SET DATEFORMAT DMY -- Format d'interprétation des dates
SELECT CAST('07/12/2026' as DATE)
SELECT CAST('2026-07-12' as DATE)
SELECT DATEPART(quarter,'2026-07-12')  --Obtenir une partie de la date
SELECT DATEADD(week,-2,'2026-07-12') -- 
SELECT DATEADD(week,-2,GETDATE()) -- Il y a deux semaine
SELECT DATEDIFF(s,'1968-09-11',GETDATE())

