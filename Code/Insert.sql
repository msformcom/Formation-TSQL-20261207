-- DML Data Manipulation Language
-- INSERT -  UPDATE - DELETE 

SELECT * FROM Production.Categories

INSERT INTO Production.Categories(categoryname, description)
VALUES('Drinks','Sodas, waters, alcohols, et l''eau')  -- dans une chaine (délimitée par ') on met deux '' pour en mettre 1

SELECT * FROM Sales.orders
WHERE custid IS NULL 


USE [TSQL]
GO

INSERT INTO [Sales].[Orders]
           ([custid]
           ,[empid]
           ,[orderdate]
           ,[requireddate]
           ,[shippeddate]
           ,[shipperid]
           ,[freight]
           ,[shipname]
           ,[shipaddress]
           ,[shipcity]
           ,[shipregion]
           ,[shippostalcode]
           ,[shipcountry])
     VALUES
           (NULL
           ,1
           ,'2007-06-06'
           ,'2007-06-10'
           ,'2007-06-09'
           ,3
           ,12
           ,'Dominique MAURAS'
           ,'18 Port de Salles'
           ,'Le Vigeant'
           ,'Vienne'
           ,'86150'
           ,'France')



USE [TSQL]
GO
SELECT * FROM Sales.Customers
INSERT INTO [Sales].[Customers]
           ([companyname]
           ,[contactname]
           ,[contacttitle]
           ,[address]
           ,[city]
           ,[postalcode]
           ,[country]
           ,[phone])
     VALUES
           ('Dom corp'
           ,'Dominique MAURAS'
           ,'Great master'
           ,'18 Port de Salles'
           ,'Le Vigeant'
           ,'86450'
           ,'France'
           ,'0198719871'
           )
GO

UPDATE Sales.Customers
SET address ='10 Port de Salles'
WHERE custid=92