/*
    Temporäre Tabellen

    Einsatz: Temporäre Tabellen speichern Zwischenergebnisse in tempdb für spätere Anweisungen.
    Pseudocode: Zwischenergebnis mit SELECT INTO erzeugen → auslesen → bei Bedarf mit DROP TABLE aufräumen.
    Tipps: # gilt in der eigenen Sitzung. ## ist auch für andere Sitzungen sichtbar und kann Namenskonflikte
    verursachen. Die globale Demo am besten einzeln ausführen.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #t;

-- Ziel: Kundendaten für die Sitzung kopieren.
-- Wirkung: SELECT INTO legt #t mit abgeleiteter Spaltendefinition an.
-- Achtung: Schlüssel und Indizes der Quelltabelle werden hier nicht mitkopiert.
SELECT *
INTO #t
FROM Customers;

-- Ziel: Die lokale Kopie lesen.
-- Wirkung: SELECT liest die zuvor angelegte #t.
-- Achtung: Ein neues Abfragefenster kann eine andere Sitzung sein.
SELECT *
FROM #t;

-- Ziel: Das Verhalten globaler temporärer Tabellen zeigen.
-- Wirkung: SELECT INTO erzeugt eine für andere Sitzungen sichtbare Kopie.
-- Achtung: Ein parallel laufendes Beispiel kann denselben Namen bereits belegen.
SELECT *
INTO ##TsqlGrundlagenKunden
FROM Customers;

-- Ziel: Die globale Kopie abfragen.
-- Wirkung: Der Zugriff verwendet den Namen mit zwei Rautezeichen.
-- Achtung: Andere Sitzungen können die Tabelle ebenfalls verwenden.
SELECT *
FROM ##TsqlGrundlagenKunden;

-- Ziel: Die globale Übungstabelle aufräumen.
-- Wirkung: DROP TABLE entfernt die Tabelle nach der Demonstration.
-- Achtung: Führe die Anweisung erst nach dem sitzungsübergreifenden Test aus.
DROP TABLE ##TsqlGrundlagenKunden;
