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
SELECT
    CompanyName,
    City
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
SELECT
    ProductName,
    UnitPrice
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
SELECT
    OrderID,
    ShippedDate
FROM dbo.Orders
WHERE ShippedDate IS NULL;

SELECT
    CompanyName
FROM dbo.Customers
WHERE Country IN ('Germany', 'France');
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: Filterbedingungen
-- ------------------------------------------------------------
-- WHERE filtert Zeilen vor der weiteren Verarbeitung.
-- Häufige Operatoren: =, <, >, >=, <=, <>, BETWEEN, IN und LIKE.
-- LIKE unterstützt Wildcards: % für beliebig viele Zeichen,
-- _ für genau ein Zeichen und [...] für eine Zeichenklasse.
--
-- Das folgende Fragment ist eine absichtlich unvollständige Vorlage:
-- SELECT *
-- FROM dbo.Orders
-- WHERE ...
-- ORDER BY ...;

-- Indizes können Filterabfragen beschleunigen; den Ausführungsplan
-- verwenden, um die tatsächliche Abfrageleistung zu prüfen.

SELECT *
FROM dbo.Orders
WHERE Freight < 10;
GO

-- Bestellungen mit Frachtkosten von mindestens 500.
SELECT *
FROM dbo.Orders
WHERE Freight >= 500;
GO

-- Ungleich kann mit <> oder != geschrieben werden.
SELECT *
FROM dbo.Orders
WHERE Freight <> 500;
GO

-- Alle Kunden, deren Firmenname mit A beginnt.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE 'A%';
GO

-- Firmennamen, die mit y enden.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE '%y';
GO

-- Firmennamen, die mit B beginnen und mit L enden.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE 'B%L';
GO

-- Firmennamen, die mit C beginnen, y enthalten und mit e enden.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE 'C%y%e';
GO

-- Falsch: jeder Vergleich benötigt links und rechts einen Ausdruck.
-- SELECT *
-- FROM dbo.Orders
-- WHERE Freight >= 10 AND <= 100;

-- Korrekt: beide Grenzen ausdrücklich prüfen.
SELECT *
FROM dbo.Orders
WHERE Freight >= 10
  AND Freight <= 100;
GO

-- BETWEEN schließt beide Grenzwerte ein.
SELECT *
FROM dbo.Orders
WHERE Freight BETWEEN 10 AND 100;
GO

-- Vergleichsoperatoren funktionieren auch mit Zeichenfolgen und Datumswerten.
SELECT *
FROM dbo.Customers
WHERE CustomerID < 'D';
GO

SELECT *
FROM dbo.Orders
WHERE OrderDate < CONVERT(date, '01.01.1998', 104)
ORDER BY OrderDate DESC;
GO

-- Bedingungen mit AND und OR kombinieren.
SELECT *
FROM dbo.Customers
WHERE Country = 'UK'
   OR Country = 'USA';
GO

-- Bestellungen mit Frachtkosten unter 100 und einem Kundencode mit A.
SELECT *
FROM dbo.Orders
WHERE Freight < 100
  AND CustomerID LIKE 'A%';
GO

-- Klammern machen die gewünschte Verknüpfung ausdrücklich sichtbar.
SELECT *
FROM dbo.Orders
WHERE Freight < 50
  AND
  (
      CustomerID LIKE '%U%'
      OR ShipCountry = 'UK'
  );
GO

-- Ohne Klammern bindet AND stärker als OR.
SELECT *
FROM dbo.Orders
WHERE ShipCountry = 'UK'
   OR Freight < 50
  AND CustomerID LIKE '%U%';
GO

-- IN ist eine kompakte Alternative zu mehreren OR-Vergleichen.
SELECT *
FROM dbo.Customers
WHERE Country IN ('UK', 'USA', 'Italy', 'Germany');
GO

SELECT *
FROM dbo.[Summary of Sales by Quarter];
GO













