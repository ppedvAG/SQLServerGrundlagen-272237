-- ============================================================
-- Modul M-010 | Unterabfragen und EXISTS
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Skalare Unterabfragen von Wertemengen unterscheiden
--   * IN für Mengenvergleiche einsetzen
--   * Existenzprüfungen mit EXISTS formulieren
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Skalare Unterabfrage
-- Ziel und Ablauf:
-- Die innere Abfrage berechnet einen einzelnen Durchschnittswert.
-- Erwartetes Ergebnis:
-- Die äußere Abfrage vergleicht jeden Produktpreis mit diesem Wert.
-- Typischer Stolperstein:
-- Liefert eine skalare Unterabfrage mehr als eine Zeile, entsteht ein Fehler.
-- Lernpunkt: Die innere Abfrage liefert genau einen Wert.
SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice >
    (SELECT AVG(UnitPrice) FROM dbo.Products);
GO

-- ------------------------------------------------------------
-- Demo 2: IN
-- Ziel und Ablauf:
-- Die Unterabfrage liefert eine Menge von CustomerID-Werten.
-- Erwartetes Ergebnis:
-- IN prüft, ob ein Kunde in dieser Menge vorkommt.
-- Typischer Stolperstein:
-- Doppelte Werte in der Unterabfrage ändern die Treffermenge nicht.
-- Lernpunkt: IN vergleicht gegen eine Wertemenge.
SELECT CompanyName
FROM dbo.Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM dbo.Orders
    WHERE ShipCountry = 'Germany'
);
GO

-- ------------------------------------------------------------
-- Demo 3: EXISTS
-- Ziel und Ablauf:
-- EXISTS beendet die Suche logisch beim ersten Treffer und benötigt keinen fachlichen Ausgabewert.
-- Erwartetes Ergebnis:
-- Die Korrelation erfolgt über o.CustomerID = c.CustomerID.
-- Typischer Stolperstein:
-- Fehlt die Korrelation, gilt EXISTS für alle äußeren Zeilen gleich.
-- Lernpunkt: EXISTS prüft nur, ob mindestens
-- eine passende Zeile existiert.
SELECT c.CompanyName
FROM dbo.Customers AS c
WHERE EXISTS
(
    SELECT 1
    FROM dbo.Orders AS o
    WHERE o.CustomerID = c.CustomerID
);
GO
