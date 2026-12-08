-- ============================================================
-- Modul M-007 | INNER, OUTER, CROSS und SELF JOIN
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Tabellen über Primär- und Fremdschlüssel verbinden
--   * INNER JOIN und LEFT JOIN fachlich unterscheiden
--   * Hierarchien mit einem SELF JOIN darstellen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: INNER JOIN
-- Ziel und Ablauf:
-- Orders.CustomerID verweist auf Customers.CustomerID.
-- Erwartetes Ergebnis:
-- Ein INNER JOIN liefert nur Bestellungen mit passendem Kunden.
-- Typischer Stolperstein:
-- Fehlt die ON-Bedingung, entsteht ein kartesisches Produkt.
-- Lernpunkt: Nur übereinstimmende Schlüssel werden verbunden.
SELECT TOP (10)
    o.OrderID,
    c.CompanyName
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;
GO

-- ------------------------------------------------------------
-- Demo 2: LEFT JOIN
-- Ziel und Ablauf:
-- Der LEFT JOIN behält jeden Kunden; fehlende Bestellungen erscheinen als NULL.
-- Erwartetes Ergebnis:
-- COUNT(o.OrderID) zählt nur vorhandene Bestellungen und ergibt bei fehlenden Treffern 0.
-- Typischer Stolperstein:
-- COUNT(*) würde beim LEFT JOIN auch die erhaltene Kundenzeile zählen.
-- Lernpunkt: LEFT JOIN behält auch Kunden ohne Bestellung.
SELECT
    c.CustomerID,
    COUNT(o.OrderID) AS Bestellungen
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID;
GO

-- ------------------------------------------------------------
-- Demo 3: SELF JOIN
-- Ziel und Ablauf:
-- Die Employees-Tabelle erhält zwei Aliase: e für Mitarbeiter und v für Vorgesetzte.
-- Erwartetes Ergebnis:
-- Auch Mitarbeiter ohne Vorgesetzten bleiben durch LEFT JOIN sichtbar.
-- Typischer Stolperstein:
-- SELF JOIN ist kein eigener JOIN-Typ, sondern dieselbe Tabelle mit verschiedenen Rollen.
-- Lernpunkt: Eine Tabelle wird mit sich selbst verbunden.
SELECT
    e.LastName AS Mitarbeiter,
    v.LastName AS Vorgesetzter
FROM dbo.Employees AS e
LEFT JOIN dbo.Employees AS v
    ON e.ReportsTo = v.EmployeeID;
GO
-- ------------------------------------------------------------
-- Weitere Beispiele: JOIN-Arten und Verknüpfungen
-- ------------------------------------------------------------
-- Überblick:
-- INNER JOIN liefert nur übereinstimmende Zeilen.
-- LEFT/RIGHT JOIN erhält alle Zeilen der linken/rechten Tabelle.
-- FULL OUTER JOIN erhält Zeilen beider Seiten, auch ohne Treffer.
-- CROSS JOIN bildet alle Kombinationen; SELF JOIN verknüpft eine Tabelle
-- mit sich selbst.
--
-- Pseudocode zur Abfrageform (kein ausführbares SQL):
-- SELECT Spalten
-- FROM Tabelle1 AS t1
-- INNER JOIN Tabelle2 AS t2 ON t1.Spalte = t2.Spalte
-- WHERE Bedingung
-- ORDER BY Spalte;

-- Bestellungen mit Kundendaten.
SELECT
    c.CustomerID,
    c.CompanyName,
    o.*
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID;
GO

-- Mitarbeitername, Bestellnummer, Frachtkosten und Bestelldatum.
SELECT
    e.LastName,
    e.FirstName,
    o.OrderDate,
    o.Freight,
    o.OrderID
FROM dbo.Orders AS o
INNER JOIN dbo.Employees AS e
    ON o.EmployeeID = e.EmployeeID;
GO

-- Bestellpositionen mit Produktname und Positionssumme.
SELECT
    od.OrderID,
    od.UnitPrice,
    od.Quantity,
    p.ProductName,
    od.UnitPrice * od.Quantity AS Positionssumme
FROM dbo.[Order Details] AS od
INNER JOIN dbo.Products AS p
    ON p.ProductID = od.ProductID;
GO

-- Mehrere Tabellen können nacheinander verbunden werden.
-- Beispiel: Kunden -> Bestellungen -> Bestellpositionen -> Produkte.
SELECT
    c.CompanyName,
    p.ProductName
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od
    ON od.OrderID = o.OrderID
INNER JOIN dbo.Products AS p
    ON p.ProductID = od.ProductID
ORDER BY
    c.CompanyName,
    p.ProductName;
GO

-- Die Abfrage um den Namen des zuständigen Mitarbeiters erweitern.
SELECT
    c.CompanyName,
    p.ProductName,
    e.LastName
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
INNER JOIN dbo.[Order Details] AS od
    ON od.OrderID = o.OrderID
INNER JOIN dbo.Products AS p
    ON p.ProductID = od.ProductID
INNER JOIN dbo.Employees AS e
    ON e.EmployeeID = o.EmployeeID
ORDER BY
    c.CompanyName,
    p.ProductName;
GO

-- LEFT JOIN findet Kunden ohne Bestellung; fehlende Werte sind NULL.
SELECT
    c.*,
    o.*
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
GO

-- RIGHT JOIN liefert hier dasselbe Ergebnis mit vertauschter Tabellenreihenfolge.
SELECT
    c.*,
    o.*
FROM dbo.Orders AS o
RIGHT JOIN dbo.Customers AS c
    ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;
GO

-- Auf fehlende Zuordnungen prüft man mit IS NULL, nicht mit = NULL.
SELECT
    o.CustomerID,
    c.CustomerID AS GefundeneCustomerID
FROM dbo.Orders AS o
LEFT JOIN dbo.Customers AS c
    ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;
GO

-- CROSS JOIN bildet alle Kunden-Bestellungs-Kombinationen.
SELECT *
FROM dbo.Customers
CROSS JOIN dbo.Orders;
GO

-- Die beiden Tabellen haben in Northwind 92 beziehungsweise 830 Zeilen.
SELECT 92 * 830 AS AnzahlKombinationen;
GO

-- Kunden und Mitarbeiter mit derselben Stadt anzeigen.
SELECT
    c.CompanyName,
    c.City AS Kundenstadt,
    e.LastName,
    e.City AS Mitarbeiterstadt
FROM dbo.Customers AS c
INNER JOIN dbo.Employees AS e
    ON c.City = e.City;
GO

-- Kundenstädte ohne Mitarbeiter finden.
SELECT
    c.CompanyName,
    c.City
FROM dbo.Customers AS c
LEFT JOIN dbo.Employees AS e
    ON c.City = e.City
WHERE e.City IS NULL;
GO

-- SELF JOIN: Mitarbeiter derselben Stadt als mögliche Vertretungspaare.
SELECT
    e1.LastName AS Mitarbeiter,
    e1.City,
    e2.LastName AS Vertretung
FROM dbo.Employees AS e1
INNER JOIN dbo.Employees AS e2
    ON e1.City = e2.City
WHERE e1.LastName <> e2.LastName
ORDER BY e1.City;
GO



















