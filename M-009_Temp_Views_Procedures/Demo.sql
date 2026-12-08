-- ============================================================
-- Modul M-009 | Temporäre Tabellen, Views und Prozeduren
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Temporäre Tabellen für Zwischenergebnisse verwenden
--   * Views als wiederverwendbare Abfragen erstellen
--   * Gespeicherte Prozeduren mit Parametern aufrufen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Temporäre Tabelle
-- Ziel und Ablauf:
-- SELECT INTO erstellt #ProduktAuswahl aus dem Abfrageergebnis in tempdb.
-- Erwartetes Ergebnis:
-- Die lokale temporäre Tabelle ist nur in der aktuellen Sitzung sichtbar.
-- Typischer Stolperstein:
-- Bei wiederholter Ausführung vorher DROP TABLE IF EXISTS verwenden.
-- Lernpunkt: Lokale temporäre Tabellen existieren in tempdb.
SELECT TOP (10)
    ProductID,
    ProductName,
    UnitPrice
INTO #ProduktAuswahl
FROM dbo.Products
ORDER BY ProductID;

SELECT *
FROM #ProduktAuswahl;

DROP TABLE #ProduktAuswahl;
GO

-- ------------------------------------------------------------
-- Demo 2: View erstellen und entfernen
-- Ziel und Ablauf:
-- Eine View speichert die Abfragedefinition, nicht automatisch eine Kopie der Daten.
-- Erwartetes Ergebnis:
-- CREATE OR ALTER macht die Demo wiederholbar; danach wird die View entfernt.
-- Typischer Stolperstein:
-- CREATE VIEW muss in SQL Server am Anfang eines Batches stehen.
-- Lernpunkt: GO trennt die CREATE-VIEW-Anweisung
-- in einen eigenen Batch.
CREATE OR ALTER VIEW dbo.vw_Schulung_Produkte
AS
SELECT
    ProductID,
    ProductName,
    UnitPrice
FROM dbo.Products;
GO

SELECT TOP (5) *
FROM dbo.vw_Schulung_Produkte;
GO

DROP VIEW dbo.vw_Schulung_Produkte;
GO

-- ------------------------------------------------------------
-- Demo 3: Prozedur mit Parameter
-- Ziel und Ablauf:
-- Der Parameter @Mindestpreis wird innerhalb der Prozedur als Filter verwendet.
-- Erwartetes Ergebnis:
-- Der Aufruf mit 50 zeigt Produkte ab diesem Preis.
-- Typischer Stolperstein:
-- Datentyp und Länge eines Parameters sollten zur gefilterten Spalte passen.
-- Lernpunkt: Parameter machen die Abfrage wiederverwendbar.
CREATE OR ALTER PROCEDURE dbo.usp_Schulung_ProdukteAbPreis
    @Mindestpreis money
AS
BEGIN
    SET NOCOUNT ON;

    SELECT ProductName, UnitPrice
    FROM dbo.Products
    WHERE UnitPrice >= @Mindestpreis;
END;
GO

EXEC dbo.usp_Schulung_ProdukteAbPreis
    @Mindestpreis = 50;
GO

DROP PROCEDURE dbo.usp_Schulung_ProdukteAbPreis;
GO


-- ------------------------------------------------------------
-- Weitere Beispiele: Views
-- ------------------------------------------------------------
-- Eine View speichert eine Abfragedefinition und kann wie eine Tabelle
-- abgefragt werden. Sie kann komplexe Abfragen vereinfachen und den Zugriff
-- auf ausgewählte Spalten beschränken.
--
-- Pseudocode (kein ausführbares SQL):
-- SELECT *
-- FROM (SELECT Spalten FROM Tabelle) AS Abfrage;

CREATE OR ALTER VIEW dbo.vVerkauf
AS
SELECT
    c.CustomerID,
    c.CompanyName,
    c.ContactName,
    c.ContactTitle,
    c.City,
    c.Country,
    o.EmployeeID,
    o.OrderDate,
    o.Freight,
    o.ShipCity,
    o.ShipCountry,
    od.UnitPrice,
    od.Quantity,
    od.OrderID,
    od.ProductID,
    e.LastName,
    e.FirstName,
    p.ProductName,
    p.UnitsInStock,
    od.UnitPrice * od.Quantity AS Possumme
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.Employees AS e
    ON o.EmployeeID = e.EmployeeID
INNER JOIN dbo.[Order Details] AS od
    ON o.OrderID = od.OrderID
INNER JOIN dbo.Products AS p
    ON od.ProductID = p.ProductID;
GO

SELECT *
FROM dbo.vVerkauf;
GO

SELECT *
FROM dbo.vVerkauf;
GO

-- DISTINCT zeigt jedes Land einmal. Die View enthält Bestellpositionen,
-- die Kundentabelle dagegen Kunden; die Anzahl der Zeilen unterscheidet sich.
SELECT DISTINCT Country
FROM dbo.vVerkauf;
GO

SELECT DISTINCT Country
FROM dbo.Customers;
GO

SELECT
    CompanyName,
    ProductName
FROM dbo.vVerkauf;
GO

-- Eine bestehende View kann mit CREATE OR ALTER aktualisiert werden.
-- Pseudocode (Platzhalter, kein ausführbares SQL):
-- CREATE OR ALTER VIEW dbo.vBeispiel
-- AS
-- SELECT Spalten
-- FROM dbo.Tabelle;

-- View entfernen, wenn sie nicht mehr benötigt wird:
-- DROP VIEW dbo.vVerkauf;

