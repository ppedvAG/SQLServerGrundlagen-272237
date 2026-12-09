/*
    Lokale Variablen und Batches

    Einsatz: Variablen halten Zwischenwerte für spätere Anweisungen im selben Batch.
    Pseudocode: Variable deklarieren → Wert setzen oder berechnen → Wert verwenden → Batch bei Bedarf mit GO
    beenden.
    Tipps: @@-Ausdrücke wie @@TRANCOUNT sind eingebaute Systemfunktionen. GO ist ein SSMS-Batchtrenner und
    beendet den Gültigkeitsbereich lokaler Variablen.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine Ganzzahlvariable bereitstellen.
-- Wirkung: DECLARE reserviert @var1 im aktuellen Batch.
-- Achtung: Ohne Initialwert ist ihr Wert NULL.
DECLARE @var1 AS INT;

-- Ziel: Der Variablen einen Beispielwert zuweisen.
-- Wirkung: SET speichert die Ganzzahl 10.
-- Achtung: Der Wert muss in den deklarierten Datentyp passen.
SET @var1 = 10;

-- Ziel: Die Zuweisung überprüfen.
-- Wirkung: SELECT gibt den aktuellen Wert aus.
-- Achtung: Der Abruf muss im selben Batch erfolgen.
SELECT @var1;

-- Ziel: Eine Variable für Frachtkosten anlegen.
-- Wirkung: MONEY erlaubt einen Geldbetrag mit vier Dezimalstellen.
-- Achtung: Für neue Berechnungen kann DECIMAL die Skalierung expliziter festlegen.
DECLARE @schnittfracht AS MONEY;

-- Ziel: Einen festen Vergleichswert einsetzen.
-- Wirkung: SET übernimmt 78,2442 als Geldwert.
-- Achtung: Der SQL-Literalwert verwendet einen Punkt als Dezimaltrennzeichen.
SET @schnittfracht = 78.2442;

-- Ziel: Frachtkosten mit dem festen Wert vergleichen.
-- Wirkung: Die Abfrage zeigt Differenz und filtert auf Werte bis zur Schwelle.
-- Achtung: Die Differenz ist bei Treffern höchstens null.
SELECT Freight,
       @schnittfracht,
       Freight - @schnittfracht AS differenz
FROM Orders
WHERE Freight <= @schnittfracht;

-- Ziel: Den tatsächlichen Frachtdurchschnitt übernehmen.
-- Wirkung: SELECT weist das skalare Aggregat der Variablen zu.
-- Achtung: AVG ignoriert NULL und kann selbst NULL liefern.
SELECT @schnittfracht = AVG(Freight)
FROM Orders;

-- Ziel: Den berechneten Durchschnitt anzeigen.
-- Wirkung: SELECT gibt den gespeicherten Wert aus.
-- Achtung: Die Variable übernimmt die Präzision ihres deklarierten Typs.
SELECT @schnittfracht;

-- Ziel: Deklaration und Initialisierung verbinden.
-- Wirkung: DECLARE legt @var2 mit dem Startwert 10 an.
-- Achtung: Der Name darf im selben Batch nur einmal deklariert werden.
DECLARE @var2 AS INT = 10;

-- Ziel: Den Initialwert kontrollieren.
-- Wirkung: SELECT zeigt @var2 im Resultset.
-- Achtung: Eine Deklaration allein erzeugt keine Ergebnismenge.
SELECT @var2;

-- Ziel: Bestellungen unter Durchschnittsfracht finden.
-- Wirkung: Die skalare Unterabfrage liefert den Durchschnitt unmittelbar im Filter.
-- Achtung: Ein NULL-Vergleich wird nicht als Treffer gewertet.
SELECT *
FROM Orders
WHERE Freight < (SELECT AVG(Freight)
                 FROM Orders);

-- Ziel: Eine um 20 Prozent erhöhte Schwelle berechnen.
-- Wirkung: Die Unterabfrage initialisiert die Variable aus dem Frachtdurchschnitt.
-- Achtung: Das Ergebnis wird auf die Skalierung von MONEY gebracht.
DECLARE @schnittfracht2 AS MONEY = (SELECT AVG(Freight) * 1.2
                                    FROM Orders);

-- Ziel: Die berechnete Schwelle als Nachricht anzeigen.
-- Wirkung: PRINT schreibt den Wert in die Registerkarte Meldungen.
-- Achtung: PRINT erzeugt kein tabellarisches Resultset.
PRINT @schnittfracht2;

-- Ziel: Bestellungen unter der erhöhten Schwelle suchen.
-- Wirkung: WHERE verwendet den gespeicherten Vergleichswert.
-- Achtung: Die Variable stammt aus demselben Batch.
SELECT *
FROM Orders
WHERE Freight < @schnittfracht2;

-- Ziel: Die Batch-Gültigkeit demonstrieren.
-- Wirkung: DECLARE initialisiert @var3 vor GO.
-- Achtung: Nach einem Batchwechsel darf der Name neu deklariert werden.
DECLARE @var3 AS INT = 10;

-- Ziel: Die Variable vor dem Batchwechsel lesen.
-- Wirkung: Die Abfrage funktioniert, solange @var3 im Batch sichtbar ist.
-- Achtung: Der nächste GO-Befehl beendet diesen Gültigkeitsbereich.
SELECT @var3;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: GO hat den Batch beendet. Die Variable @var3 ist hier nicht mehr deklariert.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select @var3

-- Ziel: Eine SSMS-Batchwiederholung zeigen.
-- Wirkung: GO 3 sendet den vorangehenden Batch dreimal.
-- Achtung: Bei Datenänderungen würde die Änderung ebenfalls mehrfach ausgeführt.
SELECT 100;

-- GO beendet den Batch in SSMS. Die Zahl wiederholt den Batch dreimal.
GO 3
