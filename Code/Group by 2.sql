-- Fonctions aggrégation <=> regroupement
SELECT count(*) ,
		AVG(unitprice),
		MIN(unitprice),
		MAX(unitprice),
		SUM(Unitprice)
FROM Production.products


SELECT * FROM Sales.Customers
SELECT COUNT(*) FROM Sales.Customers  -- Nombre d'enregistrements
SELECT COUNT(fax) FROM Sales.Customers  -- nombre de clients dont le fax est rempli
SELECT COUNT(Region) FROM Sales.Customers
SELECT COUNT(DISTINCT Region) FROM Sales.Customers

SELECT AVG(unitprice*12) FROM Production.Products
-- Pour les commandes livrées aux usa
--  Nombre de commandes -- Nombre de clients différents -- Moyenne du temps de livraison

SELECT * FROM Production.products

SELECT  categoryid,
		count(*)  AS nb,-- 77 enregistrements => 1 seule valeur
		AVG(unitprice) AS MoyUnitPrice, -- 77 unitprice => 1 seule valeur
		MIN(unitprice) AS MinUnitPrice, -- 77 unitprice => 1 seule valeur
		MAX(unitprice) AS MaxUnitPrice -- 77 unitprice => 1 seule valeur
		-- ,productname
FROM Production.products
GROUP BY categoryid

SELECT * FROM Production.products
ORDER BY categoryid
 