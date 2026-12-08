-- ============================================================
-- Modul M-003 | SELECT, DISTINCT, TOP und Aliase
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Ausgabespalten gezielt auswählen und benennen
--   * Dubletten mit DISTINCT entfernen
--   * TOP immer mit einer fachlich passenden Sortierung kombinieren
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Spalten und Alias
-- Ziel und Ablauf:
-- Aliase ändern nur die Spaltenüberschrift des Ergebnisses, nicht den Namen in der Tabelle.
-- Erwartetes Ergebnis:
-- Das Ergebnis zeigt Produkt und Preis mit lesbaren deutschen Überschriften.
-- Typischer Stolperstein:
-- Ein Alias darf in derselben SELECT-Liste nicht für einen weiteren Ausdruck verwendet werden.
-- Lernpunkt: Aliase verbessern die Lesbarkeit.
SELECT
    ProductName AS Produkt,
    UnitPrice AS Preis
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Demo 2: Eindeutige Werte
-- Ziel und Ablauf:
-- DISTINCT betrachtet die Kombination aller ausgewählten Spalten.
-- Erwartetes Ergebnis:
-- Jedes vorhandene Land erscheint höchstens einmal und wird alphabetisch sortiert.
-- Typischer Stolperstein:
-- Zusätzliche Spalten können scheinbare Dubletten wieder sichtbar machen.
-- Lernpunkt: DISTINCT entfernt Dubletten.
SELECT DISTINCT Country
FROM dbo.Customers
ORDER BY Country;
GO

-- ------------------------------------------------------------
-- Demo 3: TOP mit Sortierung
-- Ziel und Ablauf:
-- SQL Server sortiert zuerst absteigend nach Preis und bei Preisgleichheit nach Produktname.
-- Erwartetes Ergebnis:
-- Es erscheinen die fünf teuersten Produkte.
-- Typischer Stolperstein:
-- TOP ohne ORDER BY ist nicht deterministisch.
-- Lernpunkt: Mit ORDER BY wird TOP nachvollziehbar.
SELECT TOP (5)
    ProductName,
    UnitPrice
FROM dbo.Products
ORDER BY UnitPrice DESC, ProductName;
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: DISTINCT und TOP
-- ------------------------------------------------------------
-- DISTINCT entfernt doppelte Zeilen der Ergebnismenge.
-- Verwende es nicht unnötig, wenn die ausgewählten Werte bereits eindeutig
-- sind, beispielsweise bei einer Primärschlüsselspalte.
SELECT DISTINCT
    City,
    CustomerID
FROM dbo.Customers;
GO

-- TOP sollte mit einer fachlich passenden Sortierung kombiniert werden.
SELECT TOP (1)
    Freight
FROM dbo.Orders
ORDER BY Freight ASC;
GO

SELECT TOP (1)
    Freight
FROM dbo.Orders
ORDER BY Freight DESC;
GO

SELECT TOP (13) *
FROM dbo.Orders
ORDER BY Freight;
GO

SELECT TOP (10) PERCENT *
FROM dbo.Orders
ORDER BY Freight;
GO

-- WITH TIES ergänzt alle Zeilen, deren Sortierwert dem letzten
-- ausgewählten Sortierwert entspricht.
SELECT TOP (13) WITH TIES
    CustomerID,
    Freight
FROM dbo.Orders
ORDER BY Freight;
GO

-- ------------------------------------------------------------
-- Weitere Beispiele: Mengenoperatoren
-- ------------------------------------------------------------
-- UNION entfernt doppelte Ergebniszeilen; UNION ALL behält sie bei.
SELECT City
FROM dbo.Customers
UNION ALL
SELECT City
FROM dbo.Employees;
GO

SELECT 100
UNION
SELECT 200
UNION
SELECT 300
UNION
SELECT 100;
GO

-- Die SELECT-Listen eines Mengenoperators benötigen dieselbe Spaltenanzahl
-- und kompatible Datentypen.
-- Hinweis: SELECT INTO erstellt CustomersEU und kann daher nur einmal
-- ausgeführt werden, solange die Tabelle nicht entfernt wurde.
SELECT
    CustomerID,
    CompanyName,
    City,
    Country
INTO dbo.CustomersEU
FROM dbo.Customers
WHERE Country IN ('Italy', 'Ausstria', 'Germany', 'France');
GO

SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.Customers
UNION
SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.CustomersEU;
GO

SELECT
    CustomerID,
    CompanyName,
    Country
FROM dbo.Customers
UNION ALL
SELECT
    CustomerID,
    CompanyName,
    Country
FROM dbo.CustomersEU;
GO

-- INTERSECT liefert gemeinsame Zeilen; EXCEPT liefert Zeilen,
-- die nur in der ersten Abfrage vorkommen.
SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.Customers
INTERSECT
SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.CustomersEU;
GO

SELECT City
FROM dbo.Customers
INTERSECT
SELECT City
FROM dbo.CustomersEU;
GO

SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.CustomersEU
EXCEPT
SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.Customers;
GO

SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.Customers
EXCEPT
SELECT
    CustomerID,
    CompanyName,
    City,
    Country
FROM dbo.CustomersEU;
GO
