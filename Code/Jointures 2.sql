-- Jointure cross join - Toutes les combinaisons
SELECT * 
FROM Production.Products, Production.Categories

-- Jointure avec condition le categoryid de table1 = categoryid de table2
SELECT * 
FROM Production.Products, Production.Categories
WHERE Production.Products.categoryid=Production.Categories.categoryid

-- Avec Alias : Bonne pratique systématiquement utiliser l'alias dans le SELECT
SELECT PP.productname,
		PP.categoryid,
		PC.categoryname
FROM Production.Products AS PP, Production.Categories AS PC
WHERE  PP.categoryid=PC.categoryid
AND PP.unitprice>10 -- Syntaxe : mélange critère de jointure avec critère de filtre

SELECT PP.productname,
		PP.categoryid,
		PC.categoryname
FROM Production.Products AS PP 
INNER JOIN  Production.Categories AS PC
ON PP.categoryid=PC.categoryid -- condition de jointure
WHERE   PP.unitprice>10 -- la/les condition de filtrag


-- | Raison sociale client | Numero commande | date de commande




SELECT * FROM Production.Categories