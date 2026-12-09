/*
    Einfache SELECT-Abfragen

    Einsatz: Mit SELECT wählst du Spalten aus und bestimmst die Reihenfolge der Ausgabe.
    Pseudocode: Quelle wählen → benötigte Spalten angeben → bei Bedarf Alias vergeben → mit ORDER BY
    sortieren.
    Tipps: Ohne ORDER BY ist die Reihenfolge offen. Verwende bei Gleichstand einen eindeutigen zweiten
    Sortierschlüssel.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze mit Platzhaltern.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- SELECT   SPALTEN, SPALTEN, ...
-- FROM  TABELLEN, SICHTEN
-- WHERE BEDINGUNGEN
-- ORDER BY Soretieren  nach Spalte

-- Ziel: Das Schema der Kundendaten kennenlernen.
-- Wirkung: SELECT * gibt alle Spalten und Zeilen zurück.
-- Achtung: Verwende in dauerhaften Abfragen eine explizite Spaltenliste.
SELECT *
FROM Customers;

-- Ziel: Kontaktinformationen der Kunden auswählen.
-- Wirkung: Die Projektion beschränkt die Ausgabe auf fünf Felder.
-- Achtung: Die Reihenfolge der Spalten folgt der SELECT-Liste.
SELECT CustomerID,
       CompanyName,
       ContactName,
       Country,
       City
FROM Customers;

-- Ziel: Einen Tabellenalias verwenden.
-- Wirkung: c qualifiziert jede ausgewählte Kundenspalte.
-- Achtung: Aliase sind besonders bei gleichnamigen Spalten in JOINs hilfreich.
SELECT c.Country,
       c.City,
       c.CompanyName,
       c.CustomerID
FROM Customers AS c;

-- Ziel: Die wichtigsten Bestelldaten ausgeben.
-- Wirkung: Der Alias o verweist auf Orders und qualifiziert vier ausgewählte Spalten.
-- Achtung: Die Abfrage zeigt Frachtkosten pro Bestellung.
SELECT o.OrderID,
       o.CustomerID,
       o.Freight,
       o.OrderDate
FROM Orders AS o;

-- Ziel: Bestelldaten mit deutschen Überschriften ausgeben.
-- Wirkung: AS ändert die Namen im Resultset.
-- Achtung: Die ursprünglichen Spalten und Datentypen bleiben erhalten.
SELECT Freight AS Frachtkosten,
       OrderID AS BestNr,
       OrderDate AS Bestelldatum,
       CustomerID AS KundenNr
FROM Orders;

-- Ziel: Angestelltendaten ansehen.
-- Wirkung: Employees wird unter dem Alias e gelesen.
-- Achtung: SELECT * übernimmt auch später hinzugefügte Spalten.
SELECT *
FROM Employees AS e;

-- Ziel: Bestellpositionen ansehen.
-- Wirkung: Eckige Klammern begrenzen den Tabellennamen mit Leerzeichen.
-- Achtung: Eine Bestellung kann viele Positionen haben.
SELECT *
FROM [Order Details];

-- Ziel: Bestellköpfe ansehen.
-- Wirkung: Orders liefert eine Zeile je Bestellung.
-- Achtung: Detailmengen und Positionspreise stehen in Order Details.
SELECT *
FROM Orders;

-- Ziel: Kunden nach Land und Stadt sortieren.
-- Wirkung: ASC sortiert Länder aufsteigend und DESC Städte je Land absteigend.
-- Achtung: Datensätze mit gleichem Land und gleicher Stadt brauchen für stabile Ausgabe einen dritten
-- Schlüssel.
SELECT *
FROM Customers
ORDER BY Country ASC, City DESC;

-- Ziel: Den kleinsten Frachtwert finden.
-- Wirkung: TOP wählt die erste aufsteigend sortierte Zeile.
-- Achtung: Bei nullable Daten kann NULL zuerst stehen.
SELECT TOP (1) Freight
FROM Orders
ORDER BY Freight ASC;

-- Ziel: Bestellungen nach höchsten Frachtkosten anzeigen.
-- Wirkung: DESC sortiert hohe Frachtwerte an den Anfang.
-- Achtung: Ohne TOP bleiben alle Bestellungen im Ergebnis.
SELECT *
FROM Orders
ORDER BY Freight DESC;
