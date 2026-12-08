-- ############################################################
-- MODUL M-010
-- UNTERABFRAGEN
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Produkte über dem Durchschnittspreis
-- ------------------------------------------------------------
-- Die innere Abfrage berechnet den Durchschnittspreis.
--
-- Da AVG nur einen Wert zurückliefert,
-- handelt es sich um eine skalare Unterabfrage.
--
-- Die äußere Abfrage gibt alle Produkte aus,
-- deren Preis über diesem Durchschnitt liegt.

SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice >
(
    SELECT AVG(UnitPrice)
    FROM dbo.Products
);
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Kunden mit mindestens einer Bestellung
-- ------------------------------------------------------------
-- EXISTS prüft, ob die Unterabfrage
-- mindestens eine passende Zeile zurückliefert.
--
-- Die Unterabfrage ist korreliert.
-- Sie verwendet die CustomerID der äußeren Abfrage.

SELECT
    c.CompanyName
FROM dbo.Customers AS c
WHERE EXISTS
(
    SELECT 1
    FROM dbo.Orders AS o
    WHERE o.CustomerID = c.CustomerID
);
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Kunden ohne Bestellung
-- ------------------------------------------------------------
-- NOT EXISTS ist das Gegenteil von EXISTS.
--
-- Kunden werden nur ausgegeben,
-- wenn keine passende Bestellung vorhanden ist.

SELECT
    c.CompanyName
FROM dbo.Customers AS c
WHERE NOT EXISTS
(
    SELECT 1
    FROM dbo.Orders AS o
    WHERE o.CustomerID = c.CustomerID
);
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Produkte aus der Kategorie Beverages
-- ------------------------------------------------------------
-- Die Unterabfrage ermittelt die CategoryID
-- der Kategorie Beverages.
--
-- Die äußere Abfrage sucht anschließend
-- die Produkte dieser Kategorie.

SELECT
    ProductName
FROM dbo.Products
WHERE CategoryID IN
(
    SELECT CategoryID
    FROM dbo.Categories
    WHERE CategoryName = 'Beverages'
);
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Produkte mit dem höchsten Preis
-- ------------------------------------------------------------
-- MAX ermittelt den höchsten Produktpreis.
--
-- Die äußere Abfrage liefert alle Produkte,
-- deren Preis diesem Maximum entspricht.
--
-- Haben mehrere Produkte denselben höchsten Preis,
-- werden alle passenden Produkte ausgegeben.

SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice =
(
    SELECT MAX(UnitPrice)
    FROM dbo.Products
);
GO
