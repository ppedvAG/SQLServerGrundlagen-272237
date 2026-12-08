-- ============================================================
-- Modul M-004 | WHERE und Filterbedingungen
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Vergleichsoperatoren und logische Bedingungen einsetzen
--   * Bereiche und Wertelisten filtern
--   * NULL korrekt mit IS NULL beziehungsweise IS NOT NULL behandeln
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Vergleich
-- Ziel und Ablauf:
-- Die Zeichenfolge Germany steht in einfachen Hochkommas; numerische Werte benötigen keine.
-- Erwartetes Ergebnis:
-- Es erscheinen nur Kunden mit exakt diesem Länderwert.
-- Typischer Stolperstein:
-- NULL kann nie mit = NULL geprüft werden.
-- Lernpunkt: Zeichenfolgen in einfachen Hochkommas.
SELECT
    CompanyName,
    City
FROM dbo.Customers
WHERE Country = 'Germany';
GO

-- ------------------------------------------------------------
-- Demo 2: Bereich
-- Ziel und Ablauf:
-- BETWEEN ist einschließlich Unter- und Obergrenze.
-- Erwartetes Ergebnis:
-- Produkte mit Preisen von 10 bis einschließlich 30 werden aufsteigend ausgegeben.
-- Typischer Stolperstein:
-- Für halboffene Zeiträume sind >= Start und < Folgetag meist sicherer.
-- Lernpunkt: BETWEEN schließt beide Grenzen ein.
SELECT
    ProductName,
    UnitPrice
FROM dbo.Products
WHERE UnitPrice BETWEEN 10 AND 30
ORDER BY UnitPrice;
GO

-- ------------------------------------------------------------
-- Demo 3: NULL und IN
-- Ziel und Ablauf:
-- IS NULL findet fehlende Versanddaten; IN fasst mehrere Gleichheitsvergleiche zusammen.
-- Erwartetes Ergebnis:
-- Die beiden SELECT-Anweisungen liefern voneinander unabhängige Ergebnismengen.
-- Typischer Stolperstein:
-- NOT IN und NULL können überraschende Ergebnisse erzeugen.
-- Lernpunkt: NULL wird mit IS NULL geprüft.
SELECT
    OrderID,
    ShippedDate
FROM dbo.Orders
WHERE ShippedDate IS NULL;

SELECT
    CompanyName
FROM dbo.Customers
WHERE Country IN ('Germany', 'France');
GO
