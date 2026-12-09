-- Categorie 4
-- Trouver les employé qui ont augmenté le CA de la cat 4 de Plus de 10% entre 01/2007 et 01/2008

-- | empid  | Nom prenom | CACat4En012007  |  CACat4En012008 
-- | 1		| Nom prenom | CACat4En012007  |  CACat4En012008 
-- | 2		| Nom prenom | CACat4En012007  |  CACat4En012008 

-- Le CA total réalisé par l'employe 1 sur la cat 4 en 01 2007
-- Jointure + filtre + sum

-- Le CA total réalisé par l'employe 1 sur la cat 4 en 01 2008

WITH Ventes AS (
SELECT HE.empid,
		HE.firstName,
		HE.lastname ,
		(SELECT ISNULL(SUM(SOD.Qty*SOD.unitprice),0) FROM Sales.OrderDetails SOD
		INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
		INNER JOIN Production.Products PP ON PP.productid=SOD.productid
		WHERE pp.categoryid=4 AND MONTH(SO.orderdate)=01
		 AND YEAR(SO.orderdate)=2007 AND SO.empid=HE.empid) AS CA012007CAT4,
		(SELECT ISNULL(SUM(SOD.Qty*SOD.unitprice),0) FROM Sales.OrderDetails SOD
		INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
		INNER JOIN Production.Products PP ON PP.productid=SOD.productid
		WHERE pp.categoryid=4 AND MONTH(SO.orderdate)=01 
		AND YEAR(SO.orderdate)=2008 AND SO.empid=HE.empid) AS CA012008CAT4
FROM HR.Employees AS HE
)
SELECT * FROM Ventes
WHERE CA012008CAT4>=CA012007CAT4*1.1



-- Le CA total réalisé par l'employe 1 sur la cat 4 en 01 2008
-- qty * unitprice => Sales.Orderdetails
-- empid => Sales.Orders => orderid
-- categoryid=> Production.products => productid
SELECT ISNULL(SUM(SOD.Qty*SOD.unitprice),0) FROM Sales.OrderDetails SOD
INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
INNER JOIN Production.Products PP ON PP.productid=SOD.productid
WHERE pp.categoryid=4 AND MONTH(SO.orderdate)=01 AND YEAR(SO.orderdate)=2008 AND SO.empid=1

WITH Employes AS (
 SELECT HE.empid,
		HE.firstName,
		HE.lastname 
FROM Hr.Employees HE
),
CA2008 AS (
-- Calcul du CA pour cat4 pour 01/2008 pour tous les emoployes
SELECT SO.empid,
	 ISNULL(SUM(SOD.Qty*SOD.unitprice),0) AS CA012008CAT4
	 FROM Sales.OrderDetails SOD
INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
INNER JOIN Production.Products PP ON PP.productid=SOD.productid
WHERE pp.categoryid=4 AND MONTH(SO.orderdate)=01 AND YEAR(SO.orderdate)=2008 
GROUP BY SO.empid
), CA2007 AS (
-- Calcul du CA pour cat4 pour 01/2008 pour tous les emoployes
SELECT SO.empid,
	 ISNULL(SUM(SOD.Qty*SOD.unitprice),0) AS CA012007CAT4
	 FROM Sales.OrderDetails SOD
INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
INNER JOIN Production.Products PP ON PP.productid=SOD.productid
WHERE pp.categoryid=4 AND MONTH(SO.orderdate)=01 AND YEAR(SO.orderdate)=2007 
GROUP BY SO.empid
)
SELECT E.*, 
		CA012007CAT4,
		CA012008CAT4
		 FROM Employes AS E
LEFT JOIN CA2007 ON CA2007.empid=E.empid
LEFT JOIN CA2008 ON CA2008.empid=E.empid
WHERE ISNULL(CA012008CAT4,0) >= ISNULL( CA012007CAT4,0)*1.1
