/*
    Wiederholung und kombinierte Abfragen

    Einsatz: Die Beispiele verbinden Aliase, Berechnungen, Unterabfragen, JOIN und Mengenoperatoren.
    Pseudocode: Ergebniszeile definieren → Quellen verbinden → filtern → pro Teilmenge sortieren →
    Ergebnisse zusammenführen.
    Tipps: Bei Extremwerten mit TOP die Reihenfolge in jedem Teilzweig festlegen. Drucke oder prüfe
    Zwischenergebnisse, bevor du komplexe Abfragen zusammensetzt.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Bestellnummer und Fracht mit Ausgabespaltennamen zeigen.
-- Wirkung: AS benennt die Spalten im Resultset um.
-- Achtung: CustomerID ist hier absichtlich ein missverständlicher Alias für Freight.
SELECT OrderID AS BestNr,
       Freight AS CustomerID
FROM Orders;

-- Ziel: Produkte ohne Verkauf an österreichische Kunden finden.
-- Wirkung: EXCEPT zieht verkaufte Produktnamen vom Gesamtsortiment ab.
-- Achtung: Gleiche Produktnamen zählen als ein Wert. Für eindeutige Produkte die ID einbeziehen.
SELECT productname
FROM Products
EXCEPT
SELECT DISTINCT p.ProductName
FROM Customers AS c
     INNER JOIN Orders AS o
         ON o.CustomerID = c.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
     INNER JOIN Products AS p
         ON p.ProductID = od.ProductID
WHERE c.Country = 'AUSTRIA';

-- Ziel: Fehlende Kunden-Produkt-Paare finden.
-- Wirkung: CROSS JOIN bildet mögliche Kombinationen, EXCEPT zieht die tatsächlichen Käufe ab.
-- Achtung: Die Zwischenmenge wächst mit Kundenanzahl mal Produktanzahl.
SELECT c.CustomerID,
       c.CompanyName,
       p.ProductID,
       p.ProductName
FROM Customers AS c
     CROSS JOIN Products AS p
WHERE c.Country = 'Austria'
EXCEPT
SELECT c.CustomerID,
       c.CompanyName,
       p.ProductID,
       p.ProductName
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON o.OrderID = od.OrderID
     INNER JOIN Products AS p
         ON od.ProductID = p.ProductID
WHERE c.Country = 'Austria';

-- Ziel: Den Mengenvergleich für Österreich wiederholen.
-- Wirkung: Die rechte Abfrage verfolgt den Kauf über Bestellungen und Positionen.
-- Achtung: EXCEPT entfernt schon Duplikate. DISTINCT rechts ist daher redundant.
SELECT productname
FROM Products
EXCEPT
SELECT DISTINCT p.ProductName
FROM Customers AS c
     INNER JOIN Orders AS o
         ON o.CustomerID = c.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
     INNER JOIN Products AS p
         ON p.ProductID = od.ProductID
WHERE c.Country = 'AUSTRIA';

-- Ziel: Eine konstante Ausgabespalte demonstrieren.
-- Wirkung: SELECT gibt je Kundenzeile das Land und den Text EU aus.
-- Achtung: Die Konstante bewertet keine EU-Mitgliedschaft.
SELECT Country,
       'EU'
FROM Customers;

-- Ziel: Bruttofracht anhand eines festen Zuschlags berechnen.
-- Wirkung: Freight wird mit 1,19 multipliziert und zusätzlich unverändert ausgegeben.
-- Achtung: Präzision und Rundung müssen zur Abrechnung passen.
SELECT Freight * 1.19 AS BRUTTO,
       Freight AS Netto
FROM Orders;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Eine skalare Unterabfrage darf höchstens eine Zeile liefern. TOP (2) kann zwei Zeilen liefern.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select orderid, freight,
-- (select top 2 freight from orders order by freight desc)
-- from orders

-- Ziel: Die Ausgangsdaten für die Extremwertsuche ansehen.
-- Wirkung: Die Projektion zeigt Bestellnummer und Fracht.
-- Achtung: Ohne ORDER BY steht kein Extremwert garantiert zuerst.
SELECT OrderID,
       Freight
FROM Orders;

-- Ziel: Eine irreführende TOP-Kombination untersuchen.
-- Wirkung: ORDER BY sortiert die zusammengeführte Ausgabe.
-- Achtung: Die TOP-Zweige bestimmen keine verlässlichen Extremwerte. Die nächste Variante sortiert in den
-- Teilabfragen.
SELECT TOP (1) OrderID,
             Freight
FROM Orders
UNION ALL
SELECT TOP (1) OrderID,
             Freight
FROM Orders
ORDER BY Freight ASC;

-- Ziel: Teuerste und billigste Fracht in einer Liste anzeigen.
-- Wirkung: Abgeleitete Tabellen sortieren ihre TOP-Auswahl separat, UNION ALL fügt beide Zeilen zusammen.
-- Achtung: Gleichstände brauchen für eine eindeutige Auswahl einen zweiten Sortierschlüssel.
SELECT *
FROM (SELECT TOP (1) OrderID,
                   Freight
      FROM Orders
      ORDER BY Freight DESC) AS t1
UNION ALL
SELECT *
FROM (SELECT TOP (1) OrderID,
                   Freight
      FROM Orders
      ORDER BY Freight ASC) AS t2;

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #Frmax;

-- Ziel: Die Bestellung mit maximaler Fracht zwischenspeichern.
-- Wirkung: TOP mit absteigender Sortierung liefert eine Zeile für #Frmax.
-- Achtung: Gleichstände und NULL-Werte bei einer fachlichen Auswertung ausdrücklich behandeln.
SELECT TOP (1) OrderID,
               Freight
INTO #Frmax
FROM Orders
ORDER BY Freight DESC;

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #Frmin;

-- Ziel: Die Bestellung mit minimaler Fracht zwischenspeichern.
-- Wirkung: TOP mit aufsteigender Sortierung füllt #Frmin.
-- Achtung: NULL sortiert aufsteigend vor Zahlen.
SELECT TOP (1) OrderID,
               Freight
INTO #Frmin
FROM Orders
ORDER BY Freight ASC;

-- Ziel: Die gespeicherten Extremwerte gemeinsam anzeigen.
-- Wirkung: UNION ALL hängt die beiden temporären Resultsets aneinander.
-- Achtung: Beide Tabellen müssen in der aktuellen Sitzung verfügbar sein.
SELECT *
FROM #Frmax
UNION ALL
SELECT *
FROM #Frmin;
