-- ============================================================
-- Modul M-004 | WHERE und Filterbedingungen
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Vergleichsoperatoren und logische Bedingungen einsetzen
--   * Bereiche und Wertelisten filtern
--   * NULL korrekt mit IS NULL beziehungsweise IS NOT NULL behandeln
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Vergleich
-- Ziel und Ablauf:
-- Die Zeichenfolge Germany steht in einfachen Hochkommas; numerische Werte benötigen keine.
-- Erwartetes Ergebnis:
-- Es erscheinen nur Kunden mit exakt diesem Länderwert.
-- Typischer Stolperstein:
-- NULL kann nie mit = NULL geprüft werden.
-- Lernpunkt: Zeichenfolgen in einfachen Hochkommas.
SELECT CompanyName, City
FROM dbo.Customers
WHERE Country = 'Germany';
GO

-- ------------------------------------------------------------
-- Demo 2: Bereich
-- Ziel und Ablauf:
-- BETWEEN ist einschließlich Unter- und Obergrenze.
-- Erwartetes Ergebnis:
-- Produkte mit Preisen von 10 bis einschließlich 30 werden aufsteigend ausgegeben.
-- Typischer Stolperstein:
-- Für halboffene Zeiträume sind >= Start und < Folgetag meist sicherer.
-- Lernpunkt: BETWEEN schließt beide Grenzen ein.
SELECT ProductName, UnitPrice
FROM dbo.Products
WHERE UnitPrice BETWEEN 10 AND 30
ORDER BY UnitPrice;
GO

-- ------------------------------------------------------------
-- Demo 3: NULL und IN
-- Ziel und Ablauf:
-- IS NULL findet fehlende Versanddaten; IN fasst mehrere Gleichheitsvergleiche zusammen.
-- Erwartetes Ergebnis:
-- Die beiden SELECT-Anweisungen liefern voneinander unabhängige Ergebnismengen.
-- Typischer Stolperstein:
-- NOT IN und NULL können überraschende Ergebnisse erzeugen.
-- Lernpunkt: NULL wird mit IS NULL geprüft.
SELECT OrderID, ShippedDate
FROM dbo.Orders
WHERE ShippedDate IS NULL;

SELECT CompanyName
FROM dbo.Customers
WHERE Country IN ('Germany', 'France');
GO


select * 
from tabelle
where 
order by 


-- where filtert die DAtensätze , die der SQL Server 
--verarbeiten soll


-- INDIZES.. ohnbe diese wird es langasm.. Kann man im Plan sehen



--where
	=
	<
	>
	>=
	<=
	<> 	!=
	between
	in
	like -- einzige, was Wildcards kennt


	Wildcards: % steht für viele beliebige Zeichen .. auch 0






	select * from orders 
	where 
		freight < 10
   -- order by freight desc


   --Alle Orders Datensätze mit freight > 500 

   select * from orders where freight >=  500


   --Wieviele Datensätze sind nicht 500 bei Freight

   select * from orders where freight != 500



   --like

   select * from customers

   -- % steht für beliebig viele Zeichen

   --alle Kunden, die mit A beginnen
   select * from customers
   where 
			companyname like 'A%'

--Welche Kunden enden mit y im Firmenname


select * from customers
where 
	CompanyName like '%y'



--welche Kunden Kunden beginnen mit B und enden mit L

--0 ?

select * from customers
where 
	CompanyName like 'B%L'


--suche alle Kunden , 
--die mit C beginnen und mit e enden und im Namen ein
--y haben


select * from customers
where 
	CompanyName like 'C%y%e'


 --Alle Bestellungen zwischen 10 und 100
 -- inklusive


 --falsch
 select * from orders
 where freight >= 10 and <= 100


 select * from orders
 where freight >= 10 and freight <= 100


 --Alternative

 select * from orders
 where freight between 10 and 100
 --identisch mit: freight >= 10 and freight <= 100


-- > und < gehen auch mit Buchstaben oder DAtum


 select * from customers where customerid < 'D'



 --oder mit DAtum

 select * from orders where orderdate < '1.1.1998'
 order by orderdate desc



 --Spalten kombinieren:
 -- AND und OR


 --ich such e alle Kunden aus UK und USA


 select * from customers
 where country = 'UK' or country = 'USA'


 --suche in Orders alle Bestellungen,
--deren Frachtkosten < 100 sind 
--und der Kunde mit 'A' beginnt


select * from orders
where
	freight < 100 AND customerid like 'A%'



--Alle Bestellungen mit
--frachtkosten < 50 
--und customerid soll ein U enthalten 
--oder das Shipcountry = UK'

 --immer Klammer setzen
select * from orders
where
	freight < 50
	AND
	(Customerid like '%U%'  
	OR
	SHIPCOUNTRY = 'UK' )








select * from orders
where
	SHIPCOUNTRY = 'UK'
	OR
	freight < 50
	AND
	Customerid like '%U%'

	--SQL bindet das AND immer vorrangig
	

  --Wir brauchen alle Kunden
--aus UK, USA, Italy und Germany


--Customers (country)


select * from customers
where
	country = 'UK'		OR
	country = 'USA'		OR 
	COUNTRY = 'Italy'	OR 
	Country = 'Germany'


--geht das nicht besser.. im Sinne von kürzer?
--mit IN

select * from customers
where
	country in  ('UK','USA','Italy','Germany')



select * from  [dbo].[Summary of Sales by Quarter]



































