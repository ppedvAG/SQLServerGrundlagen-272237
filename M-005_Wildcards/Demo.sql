-- ============================================================
-- Modul M-005 | LIKE und Wildcards
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Mit Prozentzeichen nach beliebig vielen Zeichen suchen
--   * Mit Unterstrich genau ein Zeichen abbilden
--   * Zeichenklassen und Bereiche gezielt einsetzen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Präfixsuche
-- Ziel und Ablauf:
-- Das Prozentzeichen steht in LIKE für null bis beliebig viele Zeichen.
-- Erwartetes Ergebnis:
-- Gefunden werden Firmennamen, die mit A beginnen.
-- Typischer Stolperstein:
-- Ob Groß- und Kleinschreibung unterschieden wird, hängt von der Collation ab.
-- Lernpunkt: % steht für beliebig viele Zeichen.
SELECT CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE 'A%';
GO

-- ------------------------------------------------------------
-- Demo 2: Ein Zeichen
-- Ziel und Ablauf:
-- Jeder Unterstrich steht für genau ein Zeichen.
-- Erwartetes Ergebnis:
-- A gefolgt von vier Unterstrichen beschreibt fünfstellige Kundencodes mit A am Anfang.
-- Typischer Stolperstein:
-- Ein literaler Unterstrich muss maskiert oder als [_] geschrieben werden.
-- Lernpunkt: _ steht für genau ein Zeichen.
SELECT CustomerID
FROM dbo.Customers
WHERE CustomerID LIKE 'A____';
GO

-- ------------------------------------------------------------
-- Demo 3: Zeichenbereich
-- Ziel und Ablauf:
-- [A-C] erlaubt an der ersten Position A, B oder C.
-- Erwartetes Ergebnis:
-- Die übrigen Zeichen werden durch Prozent freigegeben.
-- Typischer Stolperstein:
-- Zeichenklassen sind SQL-Server-spezifisch und nicht in jedem DBMS gleich.
-- Lernpunkt: Klammern definieren eine Zeichenklasse.
SELECT CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE '[A-C]%';
GO

--  Wir brauchen alle Kunden
-- aus einem Land das mit U beginnt oder 
-- mit i beginnt oder mit G beginnt

 
select * from customers
where
	country in  ('U%','I%','G%')
	--nix, weil das = keine Wildcards kennt

 --muss man so schreiben

select * from customers
where
	country like 'U%'		OR
	COUNTRY like 'I%'	OR 
	Country like 'G%'


--welche Companyname gibts, 
--in denen ein % enthalten ist


select * from customers
where companyname like '%'

--Produkt-Preis
--Order Details
-- []

 --suche nach Prozent
select * from customers
where companyname like '%[%]%'



--Firma:  La maison d'Asie


--Suche alle Firmen, die im Namen ein ' haben

 -- #Escape
 select * from customers
where companyname like '%''%'


 --Eckige Klammern stehen für 1 Zeichen, können aber Bereiche abdecken
 --[0-5] steht für 0,1,2,3,4,5
 --[a-e] steht für a,b,c,d,e

 --das geht auch kürzer

 select * from customers
where
	country like 'U%'		OR
	COUNTRY like 'I%'	OR 
	Country like 'G%'

   select * from customers
where
	country like '[uig]%'
order by 1

--[a-c|r-z]	 --die Pipe steht für oder

--Was, wenn eine bestimmte Position unbekannt ist

-- 0153-234?6?8
--der _ steht für genau ein unbekanntes Zeichen


--Suche alle Kunden, derern Firmename 
--deren drittletzter Buchstabe ein A ist


select * from customers
where
	companyname like '%A__'

---1234 --> ws30


-Tabelle mit Spalte PIN

--Kunde  (Spalte PIN)

select * from kunde 
	where PIN >= 1000 and PIN <= 9999

	--geht nicht wg zB 0001


--immer 4 Stellen

--[0-9][0-9][0-9][0-9]


select * from kunde 
	where PIN not like 	 '[0-9][0-9][0-9][0-9]'



 --Suche nach 

 select * from kunden where 
 famname like 'Meyr'


 select soundex('Meier'), soundex('Maier') , soundex('Mayr')



  --Suche nach Kunden, die
  -- im Firmanname

  --sie sollen mit Abcd beginnen  oder mit s bis u
  --mit klmo enden
  --dawzischen soll ein y oder z sein
  --und der 3. letzter Buchstabe muss ein n sein


  select * from customers
  where 
		companyname like '[a-d|s-u]%[yz]%n_[klmo]'


    select * from customers
  where 
		companyname like '[a-d|s-u]%'
		and
		companyname like '%[yz]%n_[klmo]'
