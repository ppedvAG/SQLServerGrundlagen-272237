-- ############################################################
-- MODUL M-004
-- WHERE UND FILTERBEDINGUNGEN
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Produkte mit Preis über 50 anzeigen
-- ------------------------------------------------------------
-- Der Vergleichsoperator > prüft,
-- ob der Produktpreis größer als 50 ist.

SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice > 50;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Kunden aus Deutschland oder Österreich
-- ------------------------------------------------------------
-- IN prüft, ob ein Wert in einer Liste vorkommt.
-- Hier werden zwei Länder berücksichtigt.

SELECT
    CompanyName,
    Country
FROM dbo.Customers
WHERE Country IN
(
    'Germany',
    'Austria'
);
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Bestellungen ohne Versanddatum
-- ------------------------------------------------------------
-- NULL steht für einen unbekannten oder fehlenden Wert.
-- NULL darf nicht mit = NULL verglichen werden.
-- Stattdessen verwendet man IS NULL.

SELECT
    OrderID
FROM dbo.Orders
WHERE ShippedDate IS NULL;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Produkte zwischen 20 und 40
-- ------------------------------------------------------------
-- BETWEEN prüft einen Wertebereich.
-- Beide Grenzwerte sind eingeschlossen.
-- Entspricht:
-- UnitPrice >= 20 AND UnitPrice <= 40

SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice BETWEEN 20 AND 40;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Nicht eingestellte Produkte
-- ------------------------------------------------------------
-- Discontinued kennzeichnet eingestellte Produkte.
-- 0 bedeutet: Produkt ist nicht eingestellt.
-- 1 bedeutet: Produkt wurde eingestellt.

SELECT
    ProductName
FROM dbo.Products
WHERE Discontinued = 0;
GO
