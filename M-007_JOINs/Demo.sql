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
