-- ============================================================
-- M-002 | SELECT und Systemfunktionen
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
USE Northwind;
GO

-- Hinweise:
-- * Bearbeite die Aufgaben zunächst einzeln.
-- * Vergib für berechnete Spalten verständliche Aliase.
-- * Verwende für feste Datumswerte DATEFROMPARTS oder CONVERT mit Stil 104.

-- ------------------------------------------------------------
-- Teil A: SELECT und Berechnungen
-- ------------------------------------------------------------
-- Aufgabe 1 (Grundlage):
-- Gib die Werte 200 * 3, 200 / 10 und 2E4 in einer Ergebniszeile aus.
-- Benenne jede Spalte sinnvoll.
-- Tipp: SELECT kann auch ohne FROM verwendet werden.

-- Aufgabe 2 (Grundlage):
-- Zeige ProductName, UnitPrice und einen um 19 Prozent erhöhten Preis.
-- Runde beziehungsweise konvertiere den berechneten Preis auf zwei
-- Nachkommastellen. Die gespeicherten Produktdaten dürfen sich nicht ändern.
-- Tipp: Berechnung in SELECT und CAST(... AS decimal(12,2)).

-- Aufgabe 3 (Verständnis):
-- Zeige in einer Ergebniszeile den Unterschied zwischen 5 / 2 und 5.0 / 2.
-- Erkläre anschließend als Kommentar, warum die Ergebnisse verschieden sind.

-- ------------------------------------------------------------
-- Teil B: Datumsfunktionen
-- ------------------------------------------------------------
-- Aufgabe 4 (Grundlage):
-- Lege das Datum 02.12.2026 sprachunabhängig als Variable an.
-- Gib Jahr, Quartal, Monat, Tag und Namen des Wochentags aus.
-- Tipp: DATEFROMPARTS, DATEPART und DATENAME.

-- Aufgabe 5 (Grundlage):
-- Gib aktuelles Serverdatum, aktuelles Quartal sowie das Datum vor 100 Tagen aus.
-- Tipp: GETDATE, DATEPART und DATEADD.

-- Aufgabe 6 (Anwendung):
-- Berechne die Tagesdifferenz zwischen 01.01.2026 und 12.12.2026
-- in beiden Richtungen. Das zweite Ergebnis soll negativ sein.
-- Tipp: Die Reihenfolge der DATEDIFF-Argumente ist startdate, enddate.

-- Aufgabe 7 (Transfer):
-- Trage dein Geburtsdatum und optional deine Geburtszeit in Variablen ein.
-- Ermittle den Namen des Wochentags und die bisher vergangenen Stunden.
-- Tipp: datetime2, DATENAME und DATEDIFF(hour, ...).

-- Aufgabe 8 (Transfer):
-- Ermittle die Tage seit der ersten bemannten Mondlandung am 20.07.1969.
-- Verwende keine sprachabhängige Datumszeichenfolge.

-- ------------------------------------------------------------
-- Teil C: Textfunktionen
-- ------------------------------------------------------------
-- Aufgabe 9 (Grundlage):
-- Gib für '   Otto   ' den Originaltext, LTRIM, RTRIM und TRIM aus.
-- Vergleiche außerdem LEN und DATALENGTH.

-- Aufgabe 10 (Grundlage):
-- Gib aus 'abcdefgh' die ersten drei, die letzten drei und ab Position 2
-- genau vier Zeichen aus. Ersetze danach ab Position 2 vier Zeichen durch X.
-- Tipp: LEFT, RIGHT, SUBSTRING und STUFF.

-- Aufgabe 11 (Anwendung):
-- Maskiere bei '08677-9889454' und '0175435' jeweils die letzten drei
-- Zeichen durch 'xxx'. Die Lösung soll für beide Längen funktionieren.
-- Tipp: LEFT + LEN oder STUFF + LEN.

-- Aufgabe 12 (Verständnis):
-- Verkette 'A' und die Zahl 2 auf zwei sichere Arten:
-- a) mit expliziter CONVERT-Konvertierung, b) mit CONCAT.
-- Dokumentiere als Kommentar, warum SELECT 'A' + 2 fehlschlägt.

-- ------------------------------------------------------------
-- Teil D: Aggregate und Datentypen
-- ------------------------------------------------------------
-- Aufgabe 13 (Anwendung):
-- Ermittle Anzahl, niedrigsten, höchsten und durchschnittlichen UnitPrice
-- aus dbo.Products. Formatiere den Durchschnitt mit zwei Nachkommastellen.

-- Aufgabe 14 (Transfer):
-- Gib 203.50 als decimal(5,2), 'Otto' als nvarchar(50) und
-- 02.12.2026 23:56:01.876 als datetime2(3) aus.
-- Tipp: CAST, DATEFROMPARTS beziehungsweise DATETIME2FROMPARTS.
