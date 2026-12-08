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
