-- ############################################################
-- MODUL M-003
-- SELECT, DISTINCT, TOP UND ALIASE
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Alle Kundennamen anzeigen
-- ------------------------------------------------------------
-- SELECT gibt die gewünschte Spalte zurück.

SELECT
    CompanyName
FROM dbo.Customers;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Eindeutige Städte ermitteln
-- ------------------------------------------------------------
-- DISTINCT entfernt doppelte Werte.
-- Jede Stadt erscheint nur einmal.
-- ORDER BY sortiert das Ergebnis alphabetisch.

SELECT DISTINCT
    City
FROM dbo.Customers
ORDER BY City;
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Zehn günstigste Produkte anzeigen
-- ------------------------------------------------------------
-- ORDER BY UnitPrice ASC sortiert aufsteigend.
-- Das günstigste Produkt erscheint zuerst.
-- TOP (10) begrenzt das Ergebnis auf zehn Zeilen.
-- ProductName dient als zusätzliches Sortierkriterium.

SELECT TOP (10)
    ProductName,
    UnitPrice
FROM dbo.Products
ORDER BY
    UnitPrice ASC,
    ProductName;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Spaltenalias verwenden
-- ------------------------------------------------------------
-- AS ändert den Namen der Ausgabespalte.
-- Der ursprüngliche Spaltenname bleibt unverändert.

SELECT
    ProductName AS Produkt
FROM dbo.Products;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Fünf neueste Bestellungen anzeigen
-- ------------------------------------------------------------
-- DESC sortiert nach dem neuesten Datum zuerst.
-- OrderID dient als zusätzliches Sortierkriterium.

SELECT TOP (5)
    OrderID,
    OrderDate
FROM dbo.Orders
ORDER BY
    OrderDate DESC,
    OrderID DESC;
GO
