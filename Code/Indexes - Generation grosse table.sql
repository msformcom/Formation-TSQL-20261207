CREATE TABLE IndexTest(
	ID INT PRIMARY KEY IDENTITY(1,1),
	NOM NVARCHAR(50),
	PRENOM NVARCHAR(50),
	Credit DECIMAL(18,2) DEFAULT 0
	)

INSERT INTO IndexTest(Nom,prenom,credit)
VALUES('a','b',1)  -- 1 ligne dans la table

INSERT INTO IndexTest(Nom,prenom,credit)
SELECT CONCAT('z',Nom),CONCAT('h',prenom),credit+1 FROM IndexTest  -- 2 lignes dans la table

INSERT INTO IndexTest(Nom,prenom,credit)
SELECT CONCAT('e',Nom),CONCAT('r',prenom),credit+1 FROM IndexTest  -- 4 lignes dans la table

INSERT INTO IndexTest(Nom,prenom,credit)
SELECT CONCAT('u',Nom),CONCAT('s',prenom),credit+1 FROM IndexTest  -- 8 lignes dans la table

DECLARE @n INT =19
WHILE @n>0
BEGIN
	INSERT INTO IndexTest(Nom,prenom,credit)
	SELECT CONCAT(@n,Nom),CONCAT(@n,prenom),credit+1 FROM IndexTest  -- ligne de table x2
	SET @n=@n-1
END

SELECT count(*) FROM IndexTest