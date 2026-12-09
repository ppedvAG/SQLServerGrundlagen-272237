/*
    Sichten

    Einsatz: Eine normale Sicht speichert eine SELECT-Definition und stellt Abfrageergebnisse wie eine
    Tabellenquelle bereit.
    Pseudocode: Abfrage mit eindeutigen Spaltennamen bauen → Sicht in eigenem Batch definieren → abfragen
    oder weiterverknüpfen.
    Tipps: Sortiere beim Abruf. Änderungen über eine Sicht hängen von ihrer Definition ab. vVerkauf liefert
    eine Zeile pro passender Verkaufsposition.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Das Auslassungszeichen steht für eine vollständige Unterabfrage.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from (select ...) t

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Verkaufsinformationen als wiederverwendbare Sicht bereitstellen.
-- Wirkung: Die Sicht verbindet Kunden, Bestellungen, Angestellte, Positionen und Produkte. Sie berechnet
-- zusätzlich den Positionswert.
-- Achtung: Der Betrag berücksichtigt keinen Rabatt. Die Definition braucht einen eigenen Batch.
CREATE OR ALTER VIEW dbo.vVerkauf
AS
    SELECT Customers.CustomerID,
           Customers.CompanyName,
           Customers.ContactName,
           Customers.ContactTitle,
           Customers.City,
           Customers.Country,
           Orders.EmployeeID,
           Orders.OrderDate,
           Orders.Freight,
           Orders.ShipCity,
           Orders.ShipCountry,
           [Order Details].UnitPrice,
           [Order Details].Quantity,
           [Order Details].OrderID,
           [Order Details].ProductID,
           Employees.LastName,
           Employees.FirstName,
           Products.ProductName,
           Products.UnitsInStock,
           ([Order Details].UnitPrice * [Order Details].Quantity) AS Possumme
    FROM Customers
         INNER JOIN Orders
             ON Customers.CustomerID = Orders.CustomerID
         INNER JOIN Employees
             ON Orders.EmployeeID = Employees.EmployeeID
         INNER JOIN [Order Details]
             ON Orders.OrderID = [Order Details].OrderID
         INNER JOIN Products
             ON [Order Details].ProductID = Products.ProductID;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Verkaufssicht prüfen.
-- Wirkung: SELECT liest den aktuellen Tabellenstand über die Sicht.
-- Achtung: Je Bestellung können mehrere Positionen erscheinen.
SELECT *
FROM vVerkauf;

-- Ziel: Den wiederholten Abruf einer Sicht demonstrieren.
-- Wirkung: Der zweite SELECT verwendet dieselbe Definition erneut.
-- Achtung: Zwischen den Aufrufen können sich die Basisdaten ändern.
SELECT *
FROM vVerkauf;

-- Ziel: Länder mit Verkaufspositionen anzeigen.
-- Wirkung: DISTINCT reduziert die Länderwerte aus der Sicht.
-- Achtung: Länder ohne passende Verkäufe fehlen.
SELECT DISTINCT Country
FROM vVerkauf;

-- Ziel: Alle in Customers vertretenen Länder anzeigen.
-- Wirkung: DISTINCT reduziert Länder unmittelbar aus der Kundentabelle.
-- Achtung: Die Datenquelle umfasst auch Kunden ohne Bestellungen.
SELECT DISTINCT Country
FROM Customers;

-- Ziel: Firmen und gekaufte Produkte aus der Sicht ausgeben.
-- Wirkung: Die Spaltenliste nutzt den bereits definierten JOIN.
-- Achtung: Wiederholte Käufe können zu identischen Firmen-Produkt-Paaren führen.
SELECT CompanyName,
       productname
FROM vVerkauf;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: CREATE VIEW braucht nach AS eine vollständige Abfrage.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- CREATE VIEW vxy
-- as
-- select

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: ALTER VIEW braucht eine vorhandene Sicht und eine vollständige Abfrage.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- ALTER VIEW vxy
-- as
-- select..

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: CREATE OR ALTER braucht eine vollständige Abfrage.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- CREATE OR ALTER VIEW vxy
-- as
-- select

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Sicht vxy wurde in den Syntaxskizzen nicht angelegt.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- DROP VIEW vxy
