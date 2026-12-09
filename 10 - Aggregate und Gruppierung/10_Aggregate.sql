/*
    Aggregate und Gruppierung

    Einsatz: Aggregate verdichten mehrere Zeilen zu Kennzahlen, etwa Umsatz je Kunde oder Kundenanzahl je
    Stadt.
    Pseudocode: Zeilen mit WHERE filtern → nach den gewünschten Schlüsseln gruppieren → Kennzahlen berechnen
    → Gruppen mit HAVING filtern.
    Tipps: COUNT(*) zählt Zeilen. COUNT(Spalte) und die übrigen Aggregate hier ignorieren NULL. Für die
    Abfrage auf vVerkauf zuerst Kapitel 09 ausführen.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Frachtkosten mit fünf Kennzahlen zusammenfassen.
-- Wirkung: SUM, AVG, COUNT, MAX und MIN werden über Orders berechnet.
-- Achtung: COUNT(*) zählt auch Zeilen mit NULL-Fracht, die übrigen Funktionen überspringen diese Werte.
SELECT SUM(Freight) AS Summe,
       AVG(Freight),
       COUNT(*),
       MAX(Freight),
       MIN(Freight)
FROM Orders;

-- Ziel: Kunden mit vorhandener ID zählen.
-- Wirkung: COUNT(CustomerID) zählt nicht-NULL-Werte.
-- Achtung: Bei einem Primärschlüssel entspricht das der Zeilenzahl.
SELECT COUNT(CustomerID)
FROM Customers;

-- Ziel: Kunden mit eingetragener Region zählen.
-- Wirkung: COUNT(Region) lässt NULL aus.
-- Achtung: Eine leere Zeichenfolge würde mitgezählt.
SELECT COUNT(Region)
FROM Customers;

-- Ziel: Die Zahl aller Kunden bestimmen.
-- Wirkung: COUNT(*) zählt jede Zeile der Tabelle.
-- Achtung: Leere Werte in einzelnen Spalten spielen keine Rolle.
SELECT COUNT(*)
FROM Customers;

-- Ziel: Kunden pro Land zählen.
-- Wirkung: GROUP BY erzeugt eine Gruppe pro Länderwert.
-- Achtung: NULL kann eine eigene Gruppe bilden.
SELECT Country,
       COUNT(*)
FROM Customers
GROUP BY Country;

-- Ziel: Kunden pro US-Stadt zählen.
-- Wirkung: WHERE lässt US-Kunden durch, anschließend gruppiert City die verbleibenden Zeilen.
-- Achtung: Die Ausgabe enthält nur Städte mit mindestens einem Treffer.
SELECT City AS Stadt,
       COUNT(*)
FROM Customers
WHERE Country = 'USA'
GROUP BY City;

-- Ziel: Kundenzahlen pro Land und Stadt ermitteln.
-- Wirkung: Die Gruppierung verwendet beide Felder und die Ausgabe wird danach sortiert.
-- Achtung: Gleichnamige Städte unterschiedlicher Länder bleiben getrennt.
SELECT Country,
       City,
       COUNT(*)
FROM Customers
GROUP BY Country, City
ORDER BY Country, City;

-- Ziel: Durchschnittsfracht pro Angestelltem berechnen.
-- Wirkung: AVG verdichtet Bestellungen für jede EmployeeID.
-- Achtung: Das Ergebnis gewichtet jede Bestellung gleich.
SELECT EmployeeID,
       AVG(Freight)
FROM Orders
GROUP BY EmployeeID;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Merkliste der Spalten für die Umsatzberechnung.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- Companyname, Unitprice, quantity

-- Ziel: Die Positionsdaten für Kundenumsätze zusammenführen.
-- Wirkung: JOIN stellt Firma, Bestellnummer, Menge und Positionspreis bereit.
-- Achtung: Die Ausgabe hat Positionsebene und eignet sich zur Kontrolle vor dem Aggregieren.
SELECT CompanyName,
       UnitPrice,
       Quantity,
       o.OrderID
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID;

-- Ziel: Den Warenwert je Firmenname summieren.
-- Wirkung: SUM addiert Menge mal Positionspreis je Gruppe.
-- Achtung: Gleiche Firmennamen werden zusammengefasst. Rabatte sind nicht berücksichtigt.
SELECT CompanyName,
       SUM(UnitPrice * Quantity)
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
GROUP BY CompanyName;

-- Ziel: Die umsatzstärkste Firmengruppe bestimmen.
-- Wirkung: TOP wählt die erste Gruppe nach absteigender Umsatzsumme.
-- Achtung: Bei exakt gleichem Umsatz braucht es ein zweites Sortierkriterium.
SELECT TOP (1) CompanyName,
             SUM(UnitPrice * Quantity)
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
GROUP BY CompanyName
ORDER BY 2 DESC;

-- Ziel: Die teuerste Einzelposition je Firma ermitteln.
-- Wirkung: MAX vergleicht die Positionswerte innerhalb jeder Gruppe.
-- Achtung: Ein hoher Einzelwert sagt nichts über den gesamten Umsatz aus.
SELECT CompanyName,
       MAX(UnitPrice * Quantity)
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
     INNER JOIN [Order Details] AS od
         ON od.OrderID = o.OrderID
GROUP BY CompanyName
ORDER BY 1;

-- Ziel: Den Umsatz von Produkten mit Chai im Namen berechnen.
-- Wirkung: Der Produktfilter begrenzt die aufsummierten Positionen.
-- Achtung: Das Muster kann mehrere Produkte treffen. Rabatte sind ausgeschlossen.
SELECT SUM(od.Quantity * od.UnitPrice)
FROM Products AS p
     INNER JOIN [Order Details] AS od
         ON od.ProductID = p.ProductID
WHERE p.ProductName LIKE '%Chai%';

-- Ziel: Die Umsatzabfrage über vVerkauf vereinfachen.
-- Wirkung: Die Sicht liefert bereits Positionswerte und Produktnamen.
-- Achtung: Kapitel 09 muss ausgeführt sein. Die Sicht definiert die fachliche Berechnung.
SELECT SUM(Possumme)
FROM vVerkauf
WHERE productname LIKE '%Chai%';

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: WHERE wird vor der Gruppierung ausgewertet. Dort ist der Alias Anzahl noch nicht verfügbar.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select city, count(*) as Anzahl from customers
-- where anzahl > 1 ... geht nicht
-- group by city

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #t1;

-- Ziel: Kundenzahlen je Stadt als Zwischenergebnis speichern.
-- Wirkung: SELECT INTO schreibt die gruppierte Ausgabe nach #t1.
-- Achtung: Die temporäre Tabelle enthält eine Momentaufnahme.
SELECT City,
       COUNT(*) AS Anzahl
INTO #t1
FROM Customers
GROUP BY City;

-- Ziel: Städte mit mehr als einem Kunden herausfiltern.
-- Wirkung: WHERE wertet Anzahl als gespeicherte Spalte aus.
-- Achtung: Die vorherige Anweisung muss in derselben Sitzung gelaufen sein.
SELECT *
FROM #t1
WHERE anzahl > 1;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze mit Platzhaltern für eine gruppierte Abfrage.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select ...AGG
-- from Tabelle
-- where ..
-- group by sp having agg > Wert
-- Order by

-- Ziel: Städte mit mehreren Kunden direkt ermitteln.
-- Wirkung: HAVING filtert Gruppen anhand von COUNT(*).
-- Achtung: WHERE wäre für Einzelzeilen vor der Gruppierung zuständig.
SELECT City,
       COUNT(*) AS Anzahl
FROM Customers
GROUP BY City
HAVING COUNT(*) > 1;

-- Ziel: Einen Gruppenfilter auf einen Stadtnamen demonstrieren.
-- Wirkung: HAVING lässt nur die Gruppe London durch.
-- Achtung: Ein reiner Filter auf City lässt sich vor der Gruppierung als WHERE ausdrücken.
SELECT City,
       COUNT(*) AS Anzahl
FROM Customers
GROUP BY City
HAVING City = 'London';

-- Ziel: Zwischensummen für alle Gruppierungskombinationen bilden.
-- Wirkung: CUBE erzeugt Details sowie Summen nach Land, nach Stadt und insgesamt.
-- Achtung: GROUPING hilft, Summenmarker von echten NULL-Werten zu unterscheiden.
SELECT Country,
       City,
       COUNT(*)
FROM Customers
GROUP BY Country, City WITH CUBE;

-- Ziel: Hierarchische Zwischensummen bilden.
-- Wirkung: ROLLUP erzeugt Details, Landessummen und eine Gesamtsumme.
-- Achtung: Die Reihenfolge Land vor Stadt bestimmt die Hierarchie.
SELECT Country,
       City,
       COUNT(*)
FROM Customers
GROUP BY Country, City WITH ROLLUP;
