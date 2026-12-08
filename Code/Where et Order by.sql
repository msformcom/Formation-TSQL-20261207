SELECT * 
FROM Production.Products
-- WHERE  unitprice>10 AND unitprice<=20
-- WHERE unitprice BETWEEN 10 AND 20  -- entre 10 et 20 inclus
WHERE unitprice IN (10,15,15.5)

-- Tous les produits en stock (disconinued =0)
-- entre 10 € et 20 € exclus
-- dans une des catégorie 2,6,8
SELECT * FROM Production.Products
WHERE	discontinued=0 
		AND unitprice >=10 AND unitprice<20
		-- AND (categoryid=2 OR categoryid=6 OR categoryid=8)
		AND categoryid NOT IN (2,6,8)

-- Liste des employes à la retraite 60 and avant 20230
-- SQL => Structured Query Language
-- Concu pour se rapprocher du langage parlé (US)
-- Syntaxe SELECT + ALIAS => FROM => WHERE => ORDER BY
-- execution => FROM => WHERE => SELECT => ALIAS => ORDER BY

SELECT lastname,
		firstname,
		DATEADD(year,60,birthdate) AS DateRetraite
FROM HR.Employees
WHERE DATEADD(year,60,birthdate)<'2030-01-01' -- Pas possible DateRetraite<'2030-01-01'
ORDER BY  DateRetraite DESC --  possible order by DateRetraite

-- liste des commandes livrée aux USA ou en France
-- EN 2007
-- en retard de plus de 2 jours
-- ordonnées par nombre de jours de retard descendants
-- seulement les 20 premiere commandes

SELECT DISTINCT shipcountry FROM Sales.Orders

SELECT TOP 20 
	-DATEDIFF(day,shippeddate, requireddate) AS JoursRetard,
	*
FROM Sales.Orders
WHERE
DATEDIFF(day,shippeddate, requireddate)<=-2
AND shipcountry IN ('France','USA')
AND DATEPART(year,shippeddate)=2007
ORDER BY JoursRetard DESC

-- common table expression CTE
WITH Etape1 AS (
		SELECT orderid, 
		requireddate, 
		shippeddate,
		shipcountry,
		-DATEDIFF(day,shippeddate,requireddate) JoursRetard
		FROM Sales.Orders
		)
SELECT * FROM Etape1
WHERE YEAR(shippedDate)=2007
	AND  shipcountry IN ('France','USA')
	AND JoursRetard>=2
	ORDER BY JoursRetard DESC