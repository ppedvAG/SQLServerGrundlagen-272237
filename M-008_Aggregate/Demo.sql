-- ============================================================
-- Modul M-008 | Aggregatfunktionen, GROUP BY, HAVING
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Kennzahlen mit Aggregatfunktionen berechnen
--   * Zeilen mit GROUP BY zu Gruppen zusammenfassen
--   * Gruppenergebnisse mit HAVING filtern
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Gesamtkennzahlen
-- Ziel und Ablauf:
-- Ohne GROUP BY verdichten Aggregatfunktionen alle ausgewählten Zeilen zu einer Ergebniszeile.
-- Erwartetes Ergebnis:
-- COUNT, MIN, MAX und AVG liefern eine kompakte Produktübersicht.
-- Typischer Stolperstein:
-- AVG ignoriert NULL-Werte; das kann den Nenner verändern.
-- Lernpunkt: Aggregatfunktionen fassen Zeilen zusammen.
SELECT
    COUNT(*) AS Produkte,
    MIN(UnitPrice) AS Minimum,
    MAX(UnitPrice) AS Maximum,
    AVG(UnitPrice) AS Durchschnitt
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Demo 2: Gruppieren
-- Ziel und Ablauf:
-- GROUP BY erzeugt je CategoryID eine Gruppe.
-- Erwartetes Ergebnis:
-- COUNT(*) liefert die Zahl der Produkte je Kategorie.
-- Typischer Stolperstein:
-- Jede nicht aggregierte SELECT-Spalte muss in GROUP BY stehen.
-- Lernpunkt: Eine Zeile pro Gruppe.
SELECT
    CategoryID,
    COUNT(*) AS Anzahl
FROM dbo.Products
GROUP BY CategoryID
ORDER BY CategoryID;
GO

-- ------------------------------------------------------------
-- Demo 3: HAVING
-- Ziel und Ablauf:
-- WHERE filtert Zeilen vor dem Gruppieren; HAVING filtert die fertigen Gruppen.
-- Erwartetes Ergebnis:
-- Nur Kunden mit mindestens zehn Bestellungen bleiben übrig.
-- Typischer Stolperstein:
-- Aggregatbedingungen gehören in HAVING, nicht in WHERE.
-- Lernpunkt: HAVING filtert Gruppen.
SELECT
    CustomerID,
    COUNT(*) AS Bestellungen
FROM dbo.Orders
GROUP BY CustomerID
HAVING COUNT(*) >= 10
ORDER BY Bestellungen DESC;
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: Aggregatfunktionen
-- ------------------------------------------------------------
-- COUNT(*) zählt alle Zeilen; COUNT(Spalte) ignoriert NULL.
SELECT
    SUM(Freight) AS SummeFracht,
    AVG(Freight) AS DurchschnittFracht,
    COUNT(*) AS AnzahlBestellungen,
    MAX(Freight) AS HoechsteFracht,
    MIN(Freight) AS NiedrigsteFracht
FROM dbo.Orders;
GO

SELECT COUNT(CustomerID) AS Kunden
FROM dbo.Customers;
GO

SELECT COUNT(Region) AS KundenMitRegion
FROM dbo.Customers;
GO

SELECT COUNT(*) AS AlleKunden
FROM dbo.Customers;
GO

-- Anzahl der Kunden pro Land beziehungsweise Stadt.
SELECT
    Country,
    COUNT(*) AS Anzahl
FROM dbo.Customers
GROUP BY Country
ORDER BY Country;
GO

SELECT
    City AS Stadt,
    COUNT(*) AS Anzahl
FROM dbo.Customers
WHERE Country = 'USA'
GROUP BY City
ORDER BY City;
GO

SELECT
    Country,
    City,
    COUNT(*) AS Anzahl
FROM dbo.Customers
GROUP BY
    Country,
    City
ORDER BY
    Country,
    City;
GO

-- Durchschnittliche Frachtkosten pro Mitarbeiter.
SELECT
    EmployeeID,
    AVG(Freight) AS DurchschnittFracht
FROM dbo.Orders
GROUP BY EmployeeID
ORDER BY EmployeeID;
GO

-- ------------------------------------------------------------
-- Weitere Beispiele: Umsatz berechnen
-- ------------------------------------------------------------
-- Umsatz je Kunde anhand der Bestellpositionen.
SELECT
    c.CompanyName,
    od.UnitPrice,
    od.Quantity,
    o.OrderID
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od
    ON od.OrderID = o.OrderID;
GO

SELECT
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity) AS Umsatz
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od
    ON od.OrderID = o.OrderID
GROUP BY c.CompanyName
ORDER BY Umsatz DESC;
GO

-- Kunde mit dem höchsten Umsatz.
SELECT TOP (1)
    c.CompanyName,
    SUM(od.UnitPrice * od.Quantity) AS Umsatz
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od
    ON od.OrderID = o.OrderID
GROUP BY c.CompanyName
ORDER BY Umsatz DESC;
GO

-- Höchster Positionswert pro Kunde (nicht der Gesamtumsatz).
SELECT
    c.CompanyName,
    MAX(od.UnitPrice * od.Quantity) AS HoechsterPositionswert
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od
    ON od.OrderID = o.OrderID
GROUP BY c.CompanyName
ORDER BY c.CompanyName;
GO

-- Umsatz mit Produkten, deren Name Chai enthält.
SELECT
    SUM(od.Quantity * od.UnitPrice) AS Umsatz
FROM dbo.Products AS p
INNER JOIN dbo.[Order Details] AS od
    ON od.ProductID = p.ProductID
WHERE p.ProductName LIKE '%Chai%';
GO

-- Alternative: vorhandene View mit vorbereiteten Verknüpfungen verwenden.
SELECT SUM(Possumme) AS Umsatz
FROM dbo.vVerkauf
WHERE ProductName LIKE '%Chai%';
GO

-- WHERE kann kein Aggregat-Alias aus derselben SELECT-Liste filtern.
-- Dafür dient HAVING nach der Gruppierung.
SELECT
    City,
    COUNT(*) AS Anzahl
FROM dbo.Customers
GROUP BY City
HAVING COUNT(*) > 1
ORDER BY City;
GO

-- Alternativ kann das gruppierte Ergebnis in einer temporären Tabelle
-- zwischengespeichert und anschließend mit WHERE gefiltert werden.
SELECT
    City,
    COUNT(*) AS Anzahl
INTO #KundenProStadt
FROM dbo.Customers
GROUP BY City;

SELECT *
FROM #KundenProStadt
WHERE Anzahl > 1;

DROP TABLE #KundenProStadt;
GO

-- Beispiel für HAVING mit einem gruppierten Wert.
SELECT
    City,
    COUNT(*) AS Anzahl
FROM dbo.Customers
GROUP BY City
HAVING City = 'London';
GO

-- GROUP BY kann mit WITH CUBE oder WITH ROLLUP Zwischensummen ergänzen.
SELECT
    Country,
    City,
    COUNT(*) AS Anzahl
FROM dbo.Customers
GROUP BY Country, City WITH CUBE;
GO

SELECT
    Country,
    City,
    COUNT(*) AS Anzahl
FROM dbo.Customers
GROUP BY Country, City WITH ROLLUP;
GO

-- Weitere Themen für spätere Module: Prozeduren, Variablen,
-- Funktionen, CASE, WHILE und IF.








