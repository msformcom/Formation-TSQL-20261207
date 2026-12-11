-- Créer des indexes
-- Sur le critères de recherche => index non cluster
-- Sélectivité => Ramener très peu d'informations sur le total
-- Nombre de lignes de la table > 100K

-- Index cluster
-- 1 seul par table => Par defaut sur la clé primaire
-- Celui qui détermine l'ordre dans lequel sont stockées les enregistrement
-- Souvent, on  choisit une clé étrangère
-- Exemple => Factures stockées par client


-- Exemple sur sales.orders
-- custid => 1000 commandes <=> ? customers selectivité
-- empid => 8 employes => pas terrible

SELECT * FROM Sales.Orders WHERE custid=4
 

 SELECT * FROM Sales.OrderDetails WHERE Productid=4