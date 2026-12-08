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
-- Ein vorhandenes Objekt gleichen Namens wird verändert und anschließend gelöscht.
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
-- Eine vorhandene Prozedur gleichen Namens wird verändert und anschließend gelöscht.
-- Lernpunkt: Parameter machen die Abfrage wiederverwendbar.
CREATE OR ALTER PROCEDURE dbo.usp_Schulung_ProdukteAbPreis
    @Mindestpreis money
AS
BEGIN
    SET NOCOUNT ON;

    SELECT
        ProductName,
        UnitPrice
    FROM dbo.Products
    WHERE UnitPrice >= @Mindestpreis;
END;
GO

EXEC dbo.usp_Schulung_ProdukteAbPreis
    @Mindestpreis = 50;
GO

DROP PROCEDURE dbo.usp_Schulung_ProdukteAbPreis;
GO
