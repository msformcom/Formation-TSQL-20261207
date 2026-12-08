-- Liste des commandes avec companyname du client
-- orderid - datecommande - companynameclient

SELECT * FROM Sales.Orders

SELECT * FROM Sales.Customers

SELECT	SO.orderid, 
		SO.orderdate, 
		ISNULL(SC.companyname,'--') AS CompanyName
--  FROM Sales.Orders SO  LEFT JOIN Sales.Customers SC ON SO.custid=sc.custid -- Toutes les commandes même sans client
-- FROM Sales.Orders SO  RIGHT JOIN Sales.Customers SC ON SO.custid=sc.custid -- Tous les clients même sans commande
FROM Sales.Orders SO  FULL JOIN Sales.Customers SC ON SO.custid=sc.custid


--FROM T1 
--		INNER JOIN T2 ON T1.id=T2.id
--		INNER JOIN T3 ON T2.id2=T3.id

-- Liste des commandes avec
-- Nom du client - Date Commande - Nom de l'employe - Nom de la compagnie de livraison

SELECT SC.companyname,
		SO.orderdate,
	 ISNULL( CONCAT(	HE.lastname ,' ',HE.firstname),'Vente comptoir') AS EmployeeName,
	 SS.companyname AS 'ShipperName'
FROM Sales.Orders SO
	LEFT JOIN SAles.Customers SC ON SO.custid=SC.custid
	INNER JOIN Sales.Shippers SS ON SO.shipperid=SS.shipperid
	INNER JOIN HR.Employees HE ON SO.empid=HE.empid