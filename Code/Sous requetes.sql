-- liste des clients qui ont achete une imprimante en 2006 => Produit 27
-- sans acheter les cartouche (produit 45) en 2007

-- liste des clients
-- | custid | companyname | AChatProd27En2006 | AChatProd45En2007


WITH Achats AS (
						SELECT SC.custid,
								SC.companyname,
								-- nombre de produit 27 achete par le client  SC.custid en 2006 
								(SELECT ISNULL(SUM(SOD.qty),0)
								FROM Sales.OrderDetails SOD 
								INNER JOIN Sales.Orders SO ON SOD.orderid=SO.orderid
								WHERE SOD.productid=27 AND SO.custid=SC.custid AND YEAR(SO.orderdate)=2006) AS  AChatProd27En2006,
								-- nombre de produit 45 achete par le client  SC.custid en 2007  
								(SELECT ISNULL(SUM(SOD.qty),0)
								FROM Sales.OrderDetails SOD 
								INNER JOIN Sales.Orders SO ON SOD.orderid=SO.orderid
								WHERE SOD.productid=45 AND SO.custid=SC.custid AND YEAR(orderdate)=2007) AS  AChatProd45En2007
	
						FROM Sales.Customers  SC
-- Ici, le WHERE sur les colonnes 3 ou 4 est trop complexe => 
)
SELECT * FROM Achats WHERE AChatProd27En2006>0 AND AChatProd45En2007=0



-- nombre de produit 27 achete par le client  1 en 2006
SELECT ISNULL(SUM(SOD.qty),0)
FROM Sales.OrderDetails SOD 
INNER JOIN Sales.Orders SO ON SOD.orderid=SO.orderid
WHERE productid=27 AND custid=1 AND YEAR(orderdate)=2006
 