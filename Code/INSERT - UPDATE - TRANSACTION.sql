-- Idée : stocker des contacts 
-- id -- Nom -- prenom -- Numero - datenaissance

-- Store A  IdVentes  1,11,21,31
-- store B  IdVentes  2,12,22,32
-- store C  IdVentes  3,13,23,33

DROP TABLE Contacts
CREATE TABLE Contacts(
	-- Liste des colonnes avec leur type
	-- Id INT PRIMARY KEY IDENTITY(2,100) --=> 1,3,5,7
	Id UniqueIdentifier PRIMARY KEY DEFAULT newid(), -- 1/340 000000000 000000000 000000000 000000000  
	Nom NVARCHAR(50)  NULL,
	Prenom NVARCHAR(50)  NOT NULL,
	Tel VARCHAR(50) NULL,
	DateNaissance DATE NULL  -- DATE => 1 Jours pres SMALLDATETIME (1 minute pres) DATETIME DATETIME2 33ms pres
)

-- INSERTION DANS CETTE TABLE
INSERT INTO Contacts(Prenom,Tel)
VALUES (N'Pierre','17861861'),  (N'Paul','78687686')

SELECT * FROM Contacts


 -- Transaction = ensemble d'opérations (de modif) que je vais gérer de manièer ACID
 -- Atomicité => Tout ou rien
 -- Cohérence => La BDD est dans un état cohérent après une transaction
 -- Isolation => Les transactions isolées les unes des autres
 -- D
BEGIN TRANSACTION

-- Insérer mes employes dans la table des contacts
INSERT INTO Contacts(prenom,nom,dateNaissance,tel)
SELECT firstname,lastname, birthdate, Phone FROM HR.Employees

SELECT * FROM Contacts
ROLLBACK -- Annulation
COMMIT -- Validation


-- Insertion des clients
BEGIN TRAN -- Créé une transaction => Verouillage => Données plus accessibles

-- Insérer une selection dans une table existante
INSERT INTO Contacts(nom,prenom,tel)
SELECT companyname, contactname, Phone FROM Sales.Customers

SELECT * FROM Contacts

ROLLBACK -- COMMIT

SELECT * 
INTO Contacts_20261211 -- Créé une table avec les données selectionnées
FROM Contacts

SELECT * FROM Contacts_20261211

-- UPDATE 
SELECT @@TRANCOUNT
BEGIN TRAN 
UPDATE Contacts SET Nom='McCartney'
WHERE Id='A581B2EE-D64B-4AB7-A49D-0E66987A55AD'

SELECT * FROM Contacts

ROLLBACK -- COMMIT

-- UPDATE 
BEGIN TRAN
IF  @@TRANCOUNT>0
BEGIN
	UPDATE Production.products SET unitprice=unitprice*1.1 --UPDATE
	OUTPUT DELETED.productname AS NomProduit, -- SOrtir les données avant / aprs modif
			DELETED.unitprice AS Avant,
			 INSERTED.unitprice AS Apres
	WHERE unitprice>20
END
ROLLBACK -- COMMIT
SELECT * FROM Production.products

-- Ajout d'une colonne à une table existante
-- Dans ssms => BDD => Tables => Sales.Customers => Design => Ajout de la colonne =>
-- click droit dans la surface d'édition => Genérate change script
ALTER TABLE Sales.Customers ADD
	credit decimal(18, 2) NOT NULL  DEFAULT 100
-- Contrainte sur la valeur du credit
ALTER TABLE Sales.Customers ADD CONSTRAINT
	CK_Customers CHECK (Credit>=0)

-- Client 4 donne du crédit 10 € au client 5
CREATE OR ALTER PROCEDURE TransfertCredit(
	@Montant DECIMAL(18,2),
	@clientDebite INT,
	@clientCredite INT
) AS
BEGIN
	-- Commencer par valider les paramètres d'exécution
	IF @Montant <=0
	BEGIN 
		RAISERROR ( 'Le montant transféré doit être positif',16,1)
	END
	IF NOT EXISTS(SELECT * FROM Sales.Customers WHERE custid=@clientCredite)
	BEGIN
		RAISERROR ( 'Le client à créditer n''a pas été trouvé',16,1)
	END
	IF NOT EXISTS(SELECT * FROM Sales.Customers WHERE custid=@clientDebite)
	BEGIN
		RAISERROR ( 'Le client à débiter n''a pas été trouvé',16,1)
	END
				BEGIN TRY
					BEGIN TRAN

					UPDATE Sales.Customers SET Credit=credit+@Montant 	-- UPdate du client 5
					OUTPUT DELETED.companyname AS Client, DELETED.credit AS Avant, INSERTED.credit AS Apres
					WHERE Custid=@clientCredite

					UPDATE Sales.Customers SET Credit=credit-@Montant 	-- UPdate du client 4
					OUTPUT DELETED.companyname AS Client, DELETED.credit AS Avant, INSERTED.credit AS Apres
					WHERE Custid=@clientDebite
					PRINT 'Modification effectuée';
					COMMIT
				END TRY
				BEGIN CATCH
					ROLLBACK
					RAISERROR ( 'Erreur dans la transaction - Tout est annulé',16,1)
				END CATCH
END
-- Procédure stockée = Du code SQL enregistré et exécuté avec des paramètre
EXEC TransfertCredit  10 , 6 ,7868
