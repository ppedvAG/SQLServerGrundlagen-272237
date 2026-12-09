/*
    Mengenoperatoren

    Einsatz: UNION, INTERSECT und EXCEPT kombinieren oder vergleichen die Zeilen ganzer Abfrageergebnisse.
    Pseudocode: Abfragen mit kompatiblen Spalten bauen → Mengenoperator einsetzen → gemeinsames Ergebnis
    sortieren.
    Tipps: Die Spalten werden nach Position zugeordnet. UNION ALL bewahrt Wiederholungen. ORDER BY am Ende
    sortiert das Gesamtergebnis.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Zeilen zweier Abfragen zusammenführen.
-- Wirkung: UNION ordnet die beiden Spalten nach Position zu.
-- Achtung: Die Sortierung des Ergebnisses ist ohne ORDER BY offen.
SELECT 100,
       5
UNION
SELECT 500,
       10;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: UNION verlangt gleich viele Ergebnisspalten in beiden Zweigen.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- SELECT 100
-- UNION
-- SELECT 500, 10

-- Ziel: Die Duplikatentfernung veranschaulichen.
-- Wirkung: UNION gibt den wiederholten Wert 100 einmal zurück.
-- Achtung: Bei mehreren Spalten entscheidet die gesamte Zeile.
SELECT 100
UNION
SELECT 100;

-- Ziel: Wiederholungen bewusst behalten.
-- Wirkung: UNION ALL liefert beide Instanzen von 100.
-- Achtung: Nutze ALL, wenn jede Eingabezeile erhalten bleiben soll.
SELECT 100
UNION ALL
SELECT 100;

-- Ziel: Gemischte Mengenoperatoren sortieren.
-- Wirkung: UNION entfernt Duplikate in seinem Teilergebnis, UNION ALL hängt die letzte Zeile an.
-- Achtung: ORDER BY sortiert das Gesamtergebnis. Die Positionsangabe verweist auf die erste Ausgabespalte.
SELECT 50
UNION
SELECT 100
UNION ALL
SELECT 100
ORDER BY 1 DESC;

-- Ziel: Eine Vereinigung aus drei Zweigen zeigen.
-- Wirkung: Wiederholte UNION-Operatoren fassen die Werte zusammen und entfernen Dopplungen.
-- Achtung: Die Reihenfolge der Zweige garantiert keine Ausgabereihenfolge.
SELECT 100
UNION
SELECT 200
UNION
SELECT 100;

-- Ziel: Die Schnittmenge aller Kunden mit deutschen Kunden bilden.
-- Wirkung: INTERSECT behält dieselben vollständigen Zeilen aus beiden Eingaben.
-- Achtung: Die rechte Seite ist bereits eine Teilmenge. In der Praxis reicht für diese Frage WHERE.
SELECT *
FROM Customers
INTERSECT
SELECT *
FROM Customers
WHERE Country = 'Germany';

-- Ziel: Deutsche Kunden aus der Gesamtmenge abziehen.
-- Wirkung: EXCEPT bewahrt nur Zeilen, die rechts fehlen.
-- Achtung: Eine Zeile mit NULL in Country bleibt links erhalten.
SELECT *
FROM Customers
EXCEPT
SELECT *
FROM Customers
WHERE Country = 'Germany';

-- Ziel: Den direkten Vergleich mit EXCEPT untersuchen.
-- Wirkung: Ungleich filtert den Wert Germany aus.
-- Achtung: Anders als EXCEPT lässt dieser Filter NULL-Länder weg.
SELECT *
FROM Customers
WHERE Country != 'Germany';

-- Ziel: Produkte ohne Verkäufe an österreichische Kunden finden.
-- Wirkung: EXCEPT zieht die über drei JOINs gefundenen Produktnamen ab.
-- Achtung: Ein Vergleich über ProductID unterscheidet auch Produkte mit gleichem Namen.
SELECT ProductName
FROM Products
EXCEPT
SELECT DISTINCT ProductName
FROM Customers
     INNER JOIN Orders
         ON Orders.CustomerID = Customers.CustomerID
     INNER JOIN [Order Details]
         ON Orders.OrderID = [Order Details].OrderID
     INNER JOIN Products
         ON [Order Details].ProductID = Products.ProductID
WHERE Country = 'Austria';
