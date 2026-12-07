-- ############################################################
-- MODUL M-007
-- JOINs
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Bestellungen mit Kundennamen
-- ------------------------------------------------------------
-- INNER JOIN verbindet zwei Tabellen.
-- Es werden nur Datensätze ausgegeben,
-- bei denen die CustomerID übereinstimmt.
--
-- o und c sind Tabellenaliase.

SELECT
    o.OrderID,
    c.CompanyName
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON o.CustomerID = c.CustomerID;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Produkte mit Kategorienamen
-- ------------------------------------------------------------
-- Products enthält die Produkte.
-- Categories enthält die Kategorien.
-- CategoryID verbindet beide Tabellen.

SELECT
    p.ProductName,
    c.CategoryName
FROM dbo.Products AS p
INNER JOIN dbo.Categories AS c
    ON p.CategoryID = c.CategoryID;
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Kunden mit Anzahl ihrer Bestellungen
-- ------------------------------------------------------------
-- LEFT JOIN berücksichtigt alle Kunden.
-- Kunden ohne Bestellung bleiben im Ergebnis.
--
-- COUNT(o.OrderID) zählt nur vorhandene Bestellungen.
-- Bei Kunden ohne Bestellung ist das Ergebnis 0.
--
-- GROUP BY bildet eine Gruppe pro Kunde.

SELECT
    c.CompanyName,
    COUNT(o.OrderID) AS Anzahl
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
GROUP BY
    c.CustomerID,
    c.CompanyName;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Mitarbeiter und Vorgesetzte
-- ------------------------------------------------------------
-- SELF JOIN verbindet eine Tabelle mit sich selbst.
--
-- Employees wird zweimal verwendet:
-- e = Mitarbeiter
-- v = Vorgesetzter
--
-- ReportsTo enthält die EmployeeID des Vorgesetzten.
-- LEFT JOIN berücksichtigt Mitarbeiter ohne Vorgesetzten.

SELECT
    e.LastName,
    v.LastName AS Vorgesetzter
FROM dbo.Employees AS e
LEFT JOIN dbo.Employees AS v
    ON e.ReportsTo = v.EmployeeID;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Bestellpositionen mit Produktnamen
-- ------------------------------------------------------------
-- [Order Details] enthält die Bestellpositionen.
-- Products enthält die Produktinformationen.
--
-- ProductID verbindet beide Tabellen.
-- Die eckigen Klammern sind wegen des Leerzeichens
-- im Tabellennamen erforderlich.

SELECT
    d.OrderID,
    p.ProductName,
    d.Quantity
FROM dbo.[Order Details] AS d
INNER JOIN dbo.Products AS p
    ON d.ProductID = p.ProductID;
GO
