-- liste des employes
SELECT * FROM HR.Employees
EXCEPT
-- liste des employes qui ont vendu le produit 4
SELECT DISTINCT HE.*
FROM Sales.OrderDetails SOD
INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
INNER JOIN HR.employees HE ON SO.empid=HE.empid
WHERE productid=4 AND YEAR(SO.orderdate)=2007

-- liste des employes qui n'ont pas  vendu le produit 4
SELECT * FROM HR.Employees
WHERE empid NOT IN (
	-- id des employes qui ont vendu le produit 4 en 2007
	SELECT DISTINCT SO.empid
	FROM Sales.OrderDetails SOD
	INNER JOIN Sales.Orders SO ON SO.orderid=SOD.orderid
	WHERE productid=4 AND YEAR(SO.orderdate)=2007
)

