/*
    Systemfunktionen

    Einsatz: Eingebaute Funktionen berechnen Datumsgrenzen, Abstände und Textausschnitte.
    Pseudocode: Eingabewert und Typ prüfen → passende Funktion wählen → Ergebnis in SELECT anzeigen oder in
    einem Filter verwenden.
    Tipps: Datumsintervalle möglichst mit inklusiver Untergrenze und exklusiver Obergrenze formulieren.
    Funktionsaufrufe auf gefilterten Spalten können Indexsuchen erschweren.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Datums- und Frachtspalten der Bestellungen ansehen.
-- Wirkung: Die Abfrage zeigt die Basisdaten für die Funktionsbeispiele.
-- Achtung: Die Darstellung eines Datums im Raster ist vom gespeicherten Datentyp zu unterscheiden.
SELECT *
FROM Orders;

-- Ziel: Eine textbasierte Jahressuche beurteilen.
-- Wirkung: LIKE sucht 1997 im implizit konvertierten Datum.
-- Achtung: Das Ergebnis hängt vom Konvertierungsformat ab und der Filter ist für Datumsspalten ungeeignet.
SELECT *
FROM Orders
WHERE OrderDate LIKE '%1997%';

-- Ziel: Einen Fehler an der oberen Datumsgrenze zeigen.
-- Wirkung: BETWEEN schließt den 31.12.1997 um 00:00 Uhr ein.
-- Achtung: Spätere Uhrzeiten des letzten Tages fehlen.
SELECT *
FROM Orders
WHERE OrderDate BETWEEN '19970101' AND '19971231';

-- Ziel: Eine datentypspezifische Endzeit demonstrieren.
-- Wirkung: Das Ende 23:59:59.997 passt zum letzten darstellbaren DATETIME-Wert des Tages.
-- Achtung: Bei höherer Zeitauflösung können spätere Werte desselben Tages vorkommen.
SELECT *
FROM Orders
WHERE OrderDate BETWEEN '19970101' AND '1997-12-31T23:59:59.997'
ORDER BY OrderDate DESC;

-- Ziel: Bestellungen anhand des Jahres filtern.
-- Wirkung: YEAR extrahiert das Jahr pro Zeile.
-- Achtung: Ein direkter Datumsbereich ist oft günstiger für einen Index.
SELECT *
FROM Orders
WHERE YEAR(OrderDate) = 1997;

-- Ziel: Dasselbe Jahr über DATEPART abfragen.
-- Wirkung: Der Datumsteil yy liefert die Jahreszahl.
-- Achtung: Die Funktion auf OrderDate kann eine Indexsuche erschweren.
SELECT *
FROM Orders
WHERE DATEPART(yy, OrderDate) = 1997;

-- Ziel: Bestellungen aus Februar aller Jahre finden.
-- Wirkung: MONTH liefert die Monatsnummer 2.
-- Achtung: Für Februar eines bestimmten Jahres zusätzlich das Jahr eingrenzen.
SELECT *
FROM Orders
WHERE MONTH(OrderDate) = 2;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: SQL Server kennt keine Funktion QUARTER(). DATEPART(QUARTER, ...) liefert das Quartal.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from orders
-- where quarter (orderdate ) = 2      --gibts nicht

-- Ziel: Bestellungen des zweiten Quartals finden.
-- Wirkung: DATEPART mit qq ermittelt das Kalenderquartal.
-- Achtung: Der Filter gilt über alle Jahre.
SELECT *
FROM Orders
WHERE DATEPART(qq, OrderDate) = 2;

-- Ziel: Die aktuelle Serverzeit anzeigen.
-- Wirkung: GETDATE liefert Datum und Uhrzeit als DATETIME.
-- Achtung: Die ausgegebene Zeit richtet sich nach der Serverumgebung.
SELECT GETDATE();

-- Ziel: Tagesgrenzen bis zum Jahresende 2026 zählen.
-- Wirkung: DATEDIFF zählt überquerte Mitternächte bis zum Zieldatum.
-- Achtung: Das ist keine Messung vollständiger 24-Stunden-Intervalle.
SELECT DATEDIFF(DAY, GETDATE(), DATEFROMPARTS(2026, 12, 31));

-- Ziel: Versand nach dem gewünschten Liefertag erkennen.
-- Wirkung: DATEDIFF zählt die Tagesgrenzen vom Versand zum Solltermin. Ein negativer Wert zeigt verspäteten
-- Versand.
-- Achtung: Gleicher Kalendertag liefert null Tage. Fehlende Versanddaten werden nicht als verspätet
-- gewertet.
SELECT DATEDIFF(dd, ShippedDate, RequiredDate) AS Difftage,
       *
FROM Orders
WHERE DATEDIFF(dd, ShippedDate, RequiredDate) < 0;

-- Ziel: Das Datum in 100 Tagen ermitteln.
-- Wirkung: DATEADD addiert 100 Kalendertage zur Serverzeit.
-- Achtung: Die Uhrzeit bleibt im Ergebnis enthalten.
SELECT DATEADD(dd, 100, GETDATE()) AS in100Tagen;

-- Ziel: Das Datum vor 100 Tagen ermitteln.
-- Wirkung: Der negative Abstand verschiebt das Datum in die Vergangenheit.
-- Achtung: Für Geschäftstage braucht es einen Geschäftskalender.
SELECT DATEADD(dd, -100, GETDATE()) AS vor100Tagen;

-- Ziel: Den aktuellen Monatsnamen anzeigen.
-- Wirkung: DATENAME übersetzt den Monat in Text.
-- Achtung: Das Ergebnis richtet sich nach der Sitzungssprache.
SELECT DATENAME(mm, GETDATE()) AS Monat;

-- Ziel: Den Namen des heutigen Wochentags anzeigen.
-- Wirkung: DATENAME liefert den Wochentag als Text.
-- Achtung: Der sprachabhängige Name eignet sich für Anzeigezwecke.
SELECT DATENAME(dw, GETDATE()) AS Wochentag;

-- Ziel: Das Ende des aktuellen Monats finden.
-- Wirkung: EOMONTH liefert den letzten Kalendertag als DATE.
-- Achtung: Der Rückgabewert enthält keine Uhrzeit.
SELECT EOMONTH(GETDATE());

-- Ziel: Textlänge nach Entfernen nachgestellter Leerzeichen messen.
-- Wirkung: RTRIM entfernt Endleerzeichen. DATALENGTH zählt die verbliebenen Bytes.
-- Achtung: Bytes und Zeichenanzahl können sich unterscheiden.
SELECT DATALENGTH(RTRIM('otto                    '));

-- Ziel: Leerzeichen in der Bytezahl berücksichtigen.
-- Wirkung: DATALENGTH zählt die Bytes sämtlicher gespeicherter Zeichen des Literals.
-- Achtung: LEN behandelt nachgestellte Leerzeichen anders.
SELECT DATALENGTH(' otto                    ');

-- Ziel: Die ersten drei Zeichen extrahieren.
-- Wirkung: SUBSTRING liest ab Position eins drei Zeichen.
-- Achtung: Startpositionen zählen ab eins.
SELECT SUBSTRING('abcdefg', 1, 3);

-- Ziel: Einen Textanfang ersetzen.
-- Wirkung: STUFF löscht die ersten drei Zeichen und fügt sechs X ein.
-- Achtung: Die Ergebnislänge kann sich ändern.
SELECT STUFF('abcdefgh', 1, 3, 'XXXXXX');

-- Ziel: Kundenkennungen mit A auswählen und kürzen.
-- Wirkung: LEFT dient zum Filtern und liefert separat die ersten zwei Zeichen.
-- Achtung: LIKE 'A%' ist für den Filter häufig indexfreundlicher.
SELECT LEFT(CustomerID, 2)
FROM Orders
WHERE LEFT(CustomerID, 1) = 'A';

-- Ziel: Das vollständige Jahr 1997 abfragen.
-- Wirkung: Der Beginn ist inklusiv, der Jahresbeginn 1998 exklusiv.
-- Achtung: Diese Grenzen erfassen jede Uhrzeit innerhalb des Jahres.
SELECT *
FROM Orders
WHERE OrderDate >= '19970101'
      AND OrderDate < '19980101';
