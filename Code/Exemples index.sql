SELECT  Credit, COUNT(*) FROM IndexTest 
GROUP BY CRedit
WITH ROLLUP

WHERE Nom<>'Toto'

-- Créer un index sur la colonne Nom de IndexTest
CREATE INDEX IX_Nom 
ON IndexTest(Nom)


SELECT * FROM IndexTest WITH(INDEX(IX_Credit))
WHERE Credit=6

CREATE INDEX IX_Credit ON IndexTest(credit)

-- Mes contacts sont classés par categorie 
ALTER TABLE IndexTest ADD catid INT

UPDATE IndexTest SET catid=credit

-- Répartition cat 1-5 peu enregistrements
SELECT * FROM IndexTest WHERE catid=5
-- Pas d'utilisation d'index car inexistant

-- Création de l'index
CREATE INDEX IX_Cat ON IndexTest(catid)

-- Avec 5 utilisation index => cout 23 => 7K lignes
SELECT * FROM IndexTest WHERE catid=5

-- Avec 6 utilisation index => cout 76 => 26K lignes
SELECT * FROM IndexTest WHERE catid=6

-- Avec 7 sans utilisation index => cout 40 => 74K lignes
SELECT * FROM IndexTest WHERE catid=7

-- ORDRE DE STOCKAGE DES INFORMATIONS
SELECT TOP 1000 * FROM IndexTest -- Par défaut ID croissant

SELECT * FROM IndexTest WHERE catid=15 -- Cout 15

-- Changer l'index cluster => de Id à catid
-- Les lignes sont stockées dans l'ordre de catid croissant
-- Toutes les lignes de la cat 15 sont dans une seule portion de la table

SELECT * FROM IndexTest WHERE catid=15 -- Cout 3

-- L'index cluster permet de trouver rapidement les lignes d'une table selon un 
-- critère de l'index
-- Fonctionne avec peu de sélectivité
-- 1 seul par table

CREATE INDEX Ix_Prenom_Nom ON Indextest(prenom,nom)

SELECT Nom, Prenom FROM IndexTest
WHERE Nom='toto'
-- Un index sur le nom permet de sortir le nom => 
-- il est obligé d'aller chercher l'enregistrement dans la table pour trouver le prénom
DROP INDEX IX_Nom  ON IndexTest

-- Création d'un index sur le nom, mais incluant le prenom dans les pages d'index
-- Plus rapide si le select ne contient que des colonnes incluses dans l'index
CREATE INDEX IX_Nom  ON IndexTest(Nom) INCLUDE (prenom)

SELECT Nom, Prenom,credit FROM IndexTest
WHERE Nom='toto'