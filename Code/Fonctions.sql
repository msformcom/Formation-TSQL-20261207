SELECT *,
	unitprice * 1.2 AS UnitPriceTTC, -- CalculeTTC(unitprice)
	-- <15 => Bon marché
	-- 15 -30 € => Prix moyen
	-- >= 30 Cher
	CASE WHEN unitprice <15 THEN 'Bon marché'   --IndicateurPrix(unitprice) => 
		WHEN unitprice <30 THEN 'Prix moyen'
			ELSE 'Cher' END AS indicationPrix
 FROM Production.Products

 -- Fonctions scalaires => Renvoient une valeur
 DROP FUNCTION CalculeTTC
 CREATE OR ALTER FUNCTION CalculeTTC(
	@PrixHT DECIMAL(18,4) -- 18 chiffres significatifs dont 4 apres la virgule 12345678901234.5612
 ) RETURNS DECIMAL(18,4)
 AS BEGIN 
 RETURN  @PrixHT*1.21
 END

 SELECT dbo.calculeTTC(34,1)
 -- Taux 1 => 5.5
 -- Taux 2 => 12
 -- Taux 3 => 20

 -- Créer un SCHEMA => Préfixe pour mes créations
 CREATE SCHEMA DM

 -- Calcule le montant de la TVA 
  CREATE OR ALTER FUNCTION DM.calculeTVA(
	@ValeurHT DECIMAL(18,2),
	@IdTaux TINYINT -- 0-255   
 )
 RETURNS DECIMAL(18,2)
 AS 
 BEGIN
	RETURN CASE WHEN @IdTaux=0 THEN 0
				 WHEN @IdTaux=1 THEN @ValeurHT* 5.5/100
				WHEN @IdTaux=2 THEN @ValeurHT* 12/100
				WHEN @IdTaux=3  THEN @ValeurHT* 21/100
				ELSE NULL END
 END

 -- Créer une fonction dans le SCHEMA DM
 CREATE OR ALTER FUNCTION DM.calculeTTC(
	@ValeurHT DECIMAL(18,2),
	@IdTaux TINYINT -- 0-255   
 )
 RETURNS DECIMAL(18,2)
 AS 
 BEGIN
	-- Montant HT + Valeur Claculée de TVA
	RETURN @ValeurHT + DM.calculeTVA(@ValeurHT,@IdTaux)
 END

  SELECT DM.calculeTVA(100,1)
 SELECT DM.calculeTTC(100,1)

 -- SELECT produits avec colonne MONTANTTVA (3) ET MontantTTC





 SELECT *,
	dbo.calculeTTC(unitprice) AS UnitPriceTTC, -- CalculeTTC(unitprice)
	-- <15 => Bon marché
	-- 15 -30 € => Prix moyen
	-- >= 30 Cher
	CASE WHEN unitprice <15 THEN 'Bon marché'   --IndicateurPrix(unitprice) => 
		WHEN unitprice <30 THEN 'Prix moyen'
			ELSE 'Cher' END AS indicationPrix
 FROM Production.Products

 /*
	Achat 1000€ HT
	Combien vaut TVA
	0 => TVA non applicable => 0
	1 => TVA 5.5 => 1000 * 0.055
	2 => TVA 12% => 1000 * 0.12
	3 => TVA 20% => 1000 * 0.2
	else => NULL

 */

 SELECT * ,
	DM.calculeTVA(unitprice,3) AS TVA,
	DM.calculeTTC(unitprice,3) AS TTC
	-- MONTANT TVA (Taux 3)
	-- PrixTTC (Taux 3)
 FROM Production.Products

 -- function DM.NomComplet('Mauras','Dominique') => Mauras Dominique'

 -- Afficher les employes avec leur nom complet
-- Types AlPHABETIQUES
-- CHAR(10)  => Chaine de 10 carcatere 'Dom' => 'DOM       '
DECLARE @Nom CHAR(10) = 'Dom'
SELECT @Nom+'*'
-- VARCHAR(10)  => Chaine de 10 carcatere max 'Dom' => 'DOM
DECLARE @Nom VARCHAR(10) = 'Dom'
SELECT @Nom+'*'

-- NCHAR(10)  => Chaine de 10 carcatere max 'Dom' => 'DOM
DECLARE @Nom NCHAR(10) = 'Dom' -- N = Unicode VS ASCII
SELECT @Nom+'*'


-- Octet => 0-255     ASCII Correspondance lettre - nombre (0-255)
-- A => 65
-- é => FR => 176       176 => DK => ô
-- La mômô aime bien donner du blô aux pigeons

-- UNicode => 1,2,3,4 octets
DECLARE @Mot NVARCHAR(50)=N'屎炎耿'
SELECT @Mot


CREATE OR ALTER FUNCTION DM.NomComplet(
@nom NVARCHAR(50),
@prenom NVARCHAR(50)
)
RETURNS NVARCHAR(101)
AS 
BEGIN 
	RETURN CONCAT(@Prenom,' ',@nom)
END

SELECT DM.NomComplet(Lastname,firstname)
FROM HR.Employees