-- | Pour chaque commande avec jour de retard de livraison
-- | CompanyNameShipper | DateCommande | NbJoursRetard | PaysLivre
-- Ordoné par NbJoursRetard Decrroissant | Pays OrderBy col1 DESC ,col2 ASC

SELECT SS.companyname AS CompagniedeLicraison,
		SO.orderdate AS DateCommande,
		DATEDIFF(day,SO.requireddate,SO.shippeddate) AS NbJoursDeRetard,
		SO.shipcountry AS PaysLivre

FROM  Sales.orders AS SO
INNER JOIN Sales.Shippers AS SS ON SO.shipperid=SS.shipperid

ORDER BY NbJoursDeRetard DESC, PaysLivre ASC