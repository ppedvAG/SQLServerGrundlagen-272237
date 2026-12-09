/*
    TOP, DISTINCT und Mengenvergleiche

    Einsatz: Diese Anweisungen begrenzen Treffer, entfernen Duplikate oder vergleichen eine Teilmenge mit
    ihrer Quelle.
    Pseudocode: Sortierschlüssel definieren → TOP oder DISTINCT einsetzen → Teilmenge speichern → Ergebnisse
    vergleichen.
    Tipps: TOP braucht für vorhersagbare Auswahl ORDER BY. DISTINCT betrachtet die gesamte Ausgabeliste. Die
    EU-Teilmenge liegt in einer lokalen temporären Tabelle.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: DISTINCT über zwei Spalten untersuchen.
-- Wirkung: Die Kombination City und CustomerID bestimmt die Eindeutigkeit.
-- Achtung: Die eindeutige Kundenkennung verhindert hier ohnehin doppelte Paare.
SELECT DISTINCT City,
                CustomerID
FROM Customers;

-- Ziel: Den kleinsten Frachtwert bestimmen.
-- Wirkung: TOP gibt die erste aufsteigend sortierte Fracht aus.
-- Achtung: NULL-Werte würden vor Zahlen sortiert.
SELECT TOP (1) Freight
FROM Orders
ORDER BY Freight ASC;

-- Ziel: Den größten Frachtwert bestimmen.
-- Wirkung: TOP liest den ersten Eintrag der absteigenden Liste.
-- Achtung: Für die reine Kennzahl eignet sich auch MAX.
SELECT TOP (1) Freight
FROM Orders
ORDER BY Freight DESC;

-- Ziel: 13 Bestellungen mit niedriger Fracht anzeigen.
-- Wirkung: TOP begrenzt die nach Fracht sortierte Menge.
-- Achtung: Bei Gleichstand ist die Auswahl ohne weiteren Schlüssel offen.
SELECT TOP (13) *
FROM Orders
ORDER BY Freight;

-- Ziel: Die günstigsten zehn Prozent der Bestellungen anzeigen.
-- Wirkung: TOP PERCENT berechnet die Zahl aus der Ergebnismenge und rundet auf.
-- Achtung: Ändert sich die Zeilenzahl, kann sich die Anzahl der Treffer ändern.
SELECT TOP (10) PERCENT *
FROM Orders
ORDER BY Freight;

-- Ziel: Gleichstände am 13. Platz einbeziehen.
-- Wirkung: WITH TIES liefert weitere Bestellzeilen mit demselben letzten Frachtwert.
-- Achtung: Die Liste kann länger als 13 Zeilen sein. Ein Kunde kann mehrfach vorkommen.
SELECT TOP (13) WITH TIES CustomerID,
                        Freight
FROM Orders
ORDER BY Freight;

-- Ziel: Städte beider Quellen einschließlich Duplikaten sammeln.
-- Wirkung: UNION ALL hängt Kunden- und Mitarbeiterstädte aneinander.
-- Achtung: Die Ausgabe markiert ihre Herkunft nicht.
SELECT City
FROM Customers
UNION ALL
SELECT City
FROM Employees;

-- Ziel: Doppelte Zeilen bei UNION erkennen.
-- Wirkung: Die zweimal vorkommende 100 erscheint einmal.
-- Achtung: UNION garantiert keine Sortierung.
SELECT 100
UNION
SELECT 200
UNION
SELECT 300
UNION
SELECT 100;

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #CustomersEU;

-- Ziel: Eine europäische Kundenauswahl zwischenspeichern.
-- Wirkung: SELECT INTO kopiert passende Zeilen in #CustomersEU.
-- Achtung: Die Liste enthält vier Länder und bildet keine vollständige EU-Länderliste.
SELECT CustomerID,
       CompanyName,
       City,
       Country
INTO #CustomersEU
FROM Customers
WHERE Country IN ('Italy', 'Austria', 'Germany', 'France');

-- Ziel: Kundendaten und gespeicherte Auswahl vereinigen.
-- Wirkung: UNION entfernt die bereits in Customers vorkommenden Zeilen.
-- Achtung: Die Spalten müssen nach Position und Typ zusammenpassen.
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM Customers
UNION
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM #CustomersEU;

-- Ziel: Die Kundenauswahl zusätzlich zu ihren Ursprungszeilen zeigen.
-- Wirkung: UNION ALL erhält beide Vorkommen gemeinsamer Zeilen.
-- Achtung: Die Ausgabe enthält absichtlich doppelte Kunden.
SELECT CustomerID,
       CompanyName,
       Country
FROM Customers
UNION ALL
SELECT CustomerID,
       CompanyName,
       Country
FROM #CustomersEU;

-- Ziel: Übereinstimmende Kundenzeilen finden.
-- Wirkung: INTERSECT vergleicht alle vier ausgewählten Spalten.
-- Achtung: Eine Abweichung in nur einer Spalte verhindert die Übereinstimmung.
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM Customers
INTERSECT
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM #CustomersEU;

-- Ziel: Gemeinsame Städte ermitteln.
-- Wirkung: INTERSECT gibt jeden passenden Stadtnamen einmal aus.
-- Achtung: Städte gleichen Namens können in verschiedenen Ländern liegen.
SELECT City
FROM Customers
INTERSECT
SELECT City
FROM #CustomersEU;

-- Ziel: Nur in der temporären Auswahl vorhandene Kundenzeilen suchen.
-- Wirkung: EXCEPT zieht alle unveränderten Originalzeilen ab.
-- Achtung: Direkt nach der Kopie ist das Ergebnis leer.
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM #CustomersEU
EXCEPT
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM Customers;

-- Ziel: Außerhalb der temporären Auswahl liegende Kunden finden.
-- Wirkung: EXCEPT zieht die ausgewählten Zeilen von allen Kundendaten ab.
-- Achtung: Für die Gegenrichtung müssen die Zweige getauscht werden.
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM Customers
EXCEPT
SELECT CustomerID,
       CompanyName,
       City,
       Country
FROM #CustomersEU;
