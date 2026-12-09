/*
    Tabellen mit JOIN verknüpfen

    Einsatz: JOIN kombiniert Spalten aus zusammengehörigen Zeilen mehrerer Tabellen.
    Pseudocode: Ausgangstabelle wählen → Verknüpfungsschlüssel bestimmen → passenden JOIN-Typ wählen →
    Ergebnisebene prüfen.
    Tipps: INNER JOIN liefert Trefferpaare. OUTER JOIN erhält zusätzlich die gewählte Seite. CROSS JOIN
    bildet alle Kombinationen. Ein Self-Join nutzt zwei Aliase derselben Tabelle.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze für eine Abfrage mit Filtern und Sortierung.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- SELECT
-- Spalten, Spalten as ALIAS
-- ..
-- FROM TABELLE
-- WHERE
-- SPALTE > < between, in
-- , like --Wildcards: _ , % , []
-- AND | OR
-- SPALTE
-- ORDER BY SPALTE, ALIAS, Ordnungszahl asc | desc

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze für einen JOIN mit Platzhaltern.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- SELECT *
-- FROM TABELLE T1 JOIN (LEFT/RIGHT/INNER) TABELLE T2
-- ON T1.SP = T2.SP

-- Ziel: Bestellungen mit Kundeninformationen verbinden.
-- Wirkung: Der INNER JOIN verknüpft CustomerID auf beiden Seiten.
-- Achtung: Ein Kunde kann mehrfach erscheinen, einmal pro passende Bestellung.
SELECT c.CustomerID,
       c.CompanyName,
       o.*
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
ORDER BY c.CustomerID;

-- Ziel: Zuständige Angestellte pro Bestellung anzeigen.
-- Wirkung: EmployeeID verbindet Bestellungen mit dem Namen des Angestellten.
-- Achtung: Bestellungen ohne passenden Angestellten erscheinen bei INNER JOIN nicht.
SELECT e.LastName,
       e.FirstName,
       o.OrderDate,
       o.Freight,
       o.OrderID
FROM Orders AS o
     INNER JOIN Employees AS e
         ON o.EmployeeID = e.EmployeeID;

-- Ziel: Die Granularität der Bestellpositionen ansehen.
-- Wirkung: Die Tabelle enthält Positionen mit Menge und Preis.
-- Achtung: OrderID allein identifiziert üblicherweise keine einzelne Position.
SELECT *
FROM [Order Details];

-- Ziel: Produktname und Positionssumme je Bestellposition berechnen.
-- Wirkung: ProductID ergänzt den Produktnamen und UnitPrice mal Quantity ergibt den Positionswert.
-- Achtung: Verwende den historischen Positionspreis. Discount wird hier ausgelassen.
SELECT od.OrderID,
       od.UnitPrice,
       od.Quantity,
       p.ProductName,
       (od.UnitPrice * od.Quantity) AS Possumme
FROM [Order Details] AS od
     INNER JOIN Products AS p
         ON p.ProductID = od.ProductID;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze für mehrere JOINs mit Platzhaltern.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- SELECT
-- *
-- FROM TABELLE T1 JOIN TABELLE T2 ON t1.sp = t2.sp
-- JOIN TABELLE T3 ON t2.sp = t3.sp
-- JOIN TABELLE t4 on t3.sp = t4.sp

-- Ziel: Käufe mit Firmen- und Produktname darstellen.
-- Wirkung: Drei JOINs folgen Kunde, Bestellung, Position und Produkt.
-- Achtung: Die Ergebniszeile ist eine Position. Derselbe Kaufpartner kann mehrfach vorkommen.
SELECT c.CompanyName,
       p.ProductName
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
     INNER JOIN Products AS p
         ON p.ProductID = od.ProductID
ORDER BY c.CompanyName, p.ProductName;

-- Ziel: Käufe um den zuständigen Angestellten ergänzen.
-- Wirkung: EmployeeID der Bestellung verbindet Employees mit der bisherigen Verknüpfung.
-- Achtung: Ein INNER JOIN lässt nur Zeilen mit Angestelltenzuordnung durch.
SELECT c.CompanyName,
       p.ProductName,
       e.LastName
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
     INNER JOIN Products AS p
         ON p.ProductID = od.ProductID
     INNER JOIN Employees AS e
         ON e.EmployeeID = o.EmployeeID
ORDER BY c.CompanyName, p.ProductName;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: LEFT-JOIN-Skizze mit nicht definierten Tabellen und Spalten.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select *
-- from
-- Tabelle t1 left join Tabelle t2 on t1.sp = t2.sp

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: RIGHT-JOIN-Skizze mit nicht definierten Tabellen und Spalten.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select *
-- from
-- Tabelle t2 right join Tabelle t1 on t1.sp = t2.sp

-- Ziel: Kunden ohne Bestellung mit LEFT JOIN finden.
-- Wirkung: Die erhaltene Kundenseite wird nach fehlender OrderID gefiltert.
-- Achtung: Prüfe eine rechte Spalte, die bei echten Treffern nie NULL ist.
SELECT *
FROM Customers AS c
     LEFT OUTER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- Ziel: Dieselbe Suche mit RIGHT JOIN demonstrieren.
-- Wirkung: Die rechts stehenden Kunden bleiben zunächst vollständig erhalten.
-- Achtung: Vertauschte Tabellen ergeben die entsprechende LEFT-JOIN-Variante.
SELECT c.*,
       o.*
FROM Orders AS o
     RIGHT OUTER JOIN Customers AS c
         ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- Ziel: Bestellungen ohne passenden Kunden prüfen.
-- Wirkung: Orders bleibt erhalten und fehlende Kundenzuordnungen werden über IS NULL erkannt.
-- Achtung: Eine nicht gesetzte Fremdschlüsselspalte kann ebenfalls erscheinen.
SELECT o.CustomerID,
       c.CustomerID
FROM Orders AS o
     LEFT OUTER JOIN Customers AS c
         ON c.CustomerID = o.CustomerID
WHERE c.CustomerID IS NULL;

-- Ziel: Das kartesische Produkt demonstrieren.
-- Wirkung: Jede Kundenzeile wird mit jeder Bestellzeile kombiniert.
-- Achtung: Berechne die erwartete Größe vor dem Abruf großer Tabellen.
SELECT *
FROM Customers
     CROSS JOIN Orders;

-- Ziel: Die Größe eines kartesischen Produkts beispielhaft berechnen.
-- Wirkung: Die zwei angenommenen Tabellenumfänge werden multipliziert.
-- Achtung: Aktuelle Tabellenumfänge können von den Beispielzahlen abweichen.
SELECT 92 * 830;

-- Ziel: Die Kundenseite des Stadtvergleichs ansehen.
-- Wirkung: Alle Kundendaten einschließlich City werden gelesen.
-- Achtung: Die Stadt allein ist kein eindeutiger Schlüssel.
SELECT *
FROM Customers;

-- Ziel: Die Angestelltenseite des Stadtvergleichs ansehen.
-- Wirkung: Alle Angestellten einschließlich City werden gelesen.
-- Achtung: Gleichnamige Städte können in mehreren Ländern vorkommen.
SELECT *
FROM Employees;

-- Ziel: Kunden und Angestellte mit gleichem Stadtnamen finden.
-- Wirkung: Der JOIN vergleicht City auf beiden Seiten.
-- Achtung: Mehrere Kunden und Angestellte je Stadt erzeugen mehrere Paare.
SELECT c.CompanyName,
       c.City,
       e.LastName,
       e.City
FROM Customers AS c
     INNER JOIN Employees AS e
         ON c.City = e.City;

-- Ziel: Kunden aus Städten ohne passenden Angestellten finden.
-- Wirkung: LEFT JOIN mit IS NULL filtert auf fehlende Stadtzuordnungen.
-- Achtung: Das Resultset liefert Kundenzeilen. Für eine Städteliste braucht es eine passende Projektion.
SELECT c.CompanyName,
       c.City,
       e.LastName,
       e.City
FROM Customers AS c
     LEFT OUTER JOIN Employees AS e
         ON c.City = e.City
WHERE e.City IS NULL;

-- Ziel: Mögliche Stellvertretungen in derselben Stadt finden.
-- Wirkung: Zwei Aliase verbinden Employees mit sich selbst.
-- Achtung: EmployeeID schließt Selbstpaare aus. Passende Paare erscheinen in beiden Richtungen.
SELECT e1.LastName,
       e1.City,
       e2.LastName,
       e2.City
FROM Employees AS e1
     INNER JOIN Employees AS e2
         ON e1.City = e2.City
WHERE e1.EmployeeID <> e2.EmployeeID
ORDER BY e1.City;
