-- ############################################################
-- MODUL M-001
-- SQL SERVER UND SQL SERVER MANAGEMENT STUDIO
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Aktuelle Datenbank ermitteln
-- ------------------------------------------------------------
-- DB_NAME() liefert den Namen der Datenbank,
-- in deren Kontext die Abfrage ausgeführt wird.
--
-- Erwartetes Ergebnis:
-- Northwind

SELECT
    DB_NAME() AS Datenbank;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Servername und Version anzeigen
-- ------------------------------------------------------------
-- @@SERVERNAME:
-- Liefert den registrierten Namen der SQL-Server-Instanz.
--
-- @@VERSION:
-- Liefert Versions- und Buildinformationen des Servers.

SELECT
    @@SERVERNAME AS Servername,
    @@VERSION AS Version;
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Fünf Kunden alphabetisch anzeigen
-- ------------------------------------------------------------
-- SELECT bestimmt die auszugebenden Spalten.
-- FROM legt die Quelltabelle fest.
-- ORDER BY sortiert die Datensätze alphabetisch.
-- TOP (5) begrenzt die Ausgabe auf fünf Datensätze.

SELECT TOP (5)
    CustomerID,
    CompanyName
FROM dbo.Customers
ORDER BY CompanyName;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Anzahl aller Kunden ermitteln
-- ------------------------------------------------------------
-- COUNT(*) zählt sämtliche Datensätze.
-- Auch Datensätze mit NULL-Werten werden berücksichtigt.

SELECT
    COUNT(*) AS Anzahl
FROM dbo.Customers;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Zehn Produkte mit Preisen anzeigen
-- ------------------------------------------------------------
-- TOP begrenzt die Anzahl der Ergebniszeilen.
-- ORDER BY sorgt für eine nachvollziehbare Reihenfolge.

SELECT TOP (10)
    ProductName,
    UnitPrice
FROM dbo.Products
ORDER BY ProductName;
GO
