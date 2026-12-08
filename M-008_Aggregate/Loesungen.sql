-- ############################################################
-- MODUL M-008
-- AGGREGATFUNKTIONEN, GROUP BY UND HAVING
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Produkte zählen
-- ------------------------------------------------------------
-- COUNT(*) zählt sämtliche Zeilen der Tabelle.

SELECT
    COUNT(*) AS Anzahl
FROM dbo.Products;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Durchschnittspreis berechnen
-- ------------------------------------------------------------
-- AVG berechnet den arithmetischen Mittelwert.
-- NULL-Werte werden bei AVG nicht berücksichtigt.

SELECT
    AVG(UnitPrice) AS Durchschnitt
FROM dbo.Products;
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Produkte je Kategorie zählen
-- ------------------------------------------------------------
-- GROUP BY bildet Gruppen anhand der CategoryID.
-- COUNT(*) zählt die Produkte innerhalb jeder Gruppe.

SELECT
    CategoryID,
    COUNT(*) AS Anzahl
FROM dbo.Products
GROUP BY CategoryID;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Kategorien mit mindestens zehn Produkten
-- ------------------------------------------------------------
-- WHERE filtert einzelne Zeilen.
-- HAVING filtert dagegen Gruppen.
--
-- Hier werden nur Kategorien ausgegeben,
-- die mindestens zehn Produkte enthalten.

SELECT
    CategoryID,
    COUNT(*) AS Anzahl
FROM dbo.Products
GROUP BY CategoryID
HAVING COUNT(*) >= 10;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Gesamte Bestellmenge pro Produkt
-- ------------------------------------------------------------
-- SUM addiert die Werte der Spalte Quantity.
-- GROUP BY bildet eine Gruppe pro Produkt.
--
-- Ergebnis:
-- ProductID und gesamte bestellte Menge.

SELECT
    ProductID,
    SUM(Quantity) AS Gesamtmenge
FROM dbo.[Order Details]
GROUP BY ProductID;
GO
