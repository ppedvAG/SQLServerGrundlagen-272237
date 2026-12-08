-- ############################################################
-- MODUL M-009
-- TEMPORÄRE TABELLEN, VIEWS UND PROZEDUREN
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Temporäre Tabelle mit deutschen Kunden
-- ------------------------------------------------------------
-- SELECT INTO erstellt eine neue Tabelle
-- anhand des Ergebnisses einer SELECT-Abfrage.
--
-- Das #-Zeichen kennzeichnet eine lokale
-- temporäre Tabelle.
--
-- Diese Tabelle wird in tempdb gespeichert.

SELECT
    CustomerID,
    CompanyName
INTO #KundenDE
FROM dbo.Customers
WHERE Country = 'Germany';

-- Inhalt der temporären Tabelle kontrollieren.
SELECT *
FROM #KundenDE;

-- Temporäre Tabelle nach der Übung entfernen.
DROP TABLE #KundenDE;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: View für Produktnamen und Preise
-- ------------------------------------------------------------
-- Eine View ist eine gespeicherte Abfragedefinition.
-- Sie kann wie eine Tabelle abgefragt werden.
--
-- CREATE OR ALTER erstellt die View,
-- falls sie nicht vorhanden ist.
-- Andernfalls wird die Definition aktualisiert.
-- Die anschließende Bereinigung löscht auch eine zuvor vorhandene View.
--
-- CREATE VIEW muss in einem eigenen Batch stehen.

CREATE OR ALTER VIEW dbo.vw_Uebung_Produkte
AS
SELECT
    ProductName,
    UnitPrice
FROM dbo.Products;
GO

-- View abfragen.
SELECT *
FROM dbo.vw_Uebung_Produkte;
GO

-- View wieder entfernen.
DROP VIEW dbo.vw_Uebung_Produkte;
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Gespeicherte Prozedur mit Parameter
-- ------------------------------------------------------------
-- Eine Stored Procedure speichert ausführbaren T-SQL-Code.
--
-- @Land ist ein Eingabeparameter.
-- Beim Aufruf wird der gewünschte Ländername übergeben.
--
-- SET NOCOUNT ON unterdrückt die Meldung
-- über die Anzahl betroffener Zeilen.
-- Eine vorhandene Prozedur gleichen Namens wird geändert und danach gelöscht.

CREATE OR ALTER PROCEDURE dbo.usp_Uebung_Kunden
    @Land nvarchar(30)
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        CompanyName
    FROM dbo.Customers
    WHERE Country = @Land;
END;
GO

-- Prozedur ausführen.
EXEC dbo.usp_Uebung_Kunden
    @Land = N'Germany';
GO

-- Prozedur wieder entfernen.
DROP PROCEDURE dbo.usp_Uebung_Kunden;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Temporäre Produkttabelle zählen
-- ------------------------------------------------------------
-- Zuerst wird eine temporäre Tabelle erzeugt.
-- Anschließend werden ihre Zeilen gezählt.

SELECT
    ProductID
INTO #IDs
FROM dbo.Products;

SELECT
    COUNT(*) AS Anzahl
FROM #IDs;

-- Temporäre Tabelle entfernen.
DROP TABLE #IDs;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: View für Bestellungen erstellen
-- ------------------------------------------------------------
-- Die View stellt OrderID und CustomerID bereit.
-- Die zugrunde liegende Tabelle bleibt unverändert.
-- Eine vorhandene View gleichen Namens wird geändert und danach gelöscht.

CREATE OR ALTER VIEW dbo.vw_Uebung_Bestellungen
AS
SELECT
    OrderID,
    CustomerID
FROM dbo.Orders;
GO

-- Die ersten zehn Datensätze anzeigen.
SELECT TOP (10) *
FROM dbo.vw_Uebung_Bestellungen;
GO

-- View wieder entfernen.
DROP VIEW dbo.vw_Uebung_Bestellungen;
GO
