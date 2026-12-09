/*
    Benutzerdefinierte Funktionen

    Einsatz: Skalare Funktionen kapseln Berechnungen, die in SELECT oder WHERE als Ausdruck nutzbar sind.
    Pseudocode: Parameter und Rückgabetyp definieren → Funktion in eigenem Batch erstellen → mit Schemanamen
    aufrufen.
    Tipps: Rechnungssummen verwenden Positionspreise ohne Rabatt. Die berechnete Spalte ändert dbo.Orders
    dauerhaft. Diese DDL-Demo nur in der Übungsdatenbank ausführen.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze für skalare und tabellenwertige Funktionen mit Platzhaltern.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select f(Wert), f(spalte) from f(Wert) where f(Spalte) > (F(wert)

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Funktionsschablone enthält keinen gültigen Rückgabeausdruck.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- create or alter function fdemo(@par1 int, @par2 int)
-- returns int
-- as
-- Begin
-- return ()
-- end

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine skalare Multiplikation wiederverwendbar machen.
-- Wirkung: fCalc nimmt zwei INT-Argumente entgegen und liefert das Produkt.
-- Achtung: Das Produkt kann den Wertebereich von INT überschreiten.
CREATE OR ALTER FUNCTION dbo.fCalc (
    @Wert1 INT,
    @Wert2 INT
)
RETURNS INT
AS
BEGIN
    -- Ziel: Das Produkt zurückgeben.
    -- Wirkung: RETURN liefert die Multiplikation der Eingabewerte.
    -- Achtung: Die Rückgabe muss in einen INT passen.
    RETURN (SELECT @Wert1 * @Wert2);
END;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Multiplikationsfunktion testen.
-- Wirkung: Der skalare Aufruf liefert für 12 und 3 den Wert 36.
-- Achtung: Der benutzerdefinierte Funktionsname wird mit dbo qualifiziert.
SELECT dbo.fCalc(12, 3);

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Funktion ist hier noch nicht definiert. Der gültige Aufruf mit dbo. folgt nach der
-- Definition.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select fRngSumme(10248)

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine Funktionsdefinition wiederholt anwenden.
-- Wirkung: CREATE OR ALTER definiert denselben Funktionskörper erneut.
-- Achtung: Die Definition muss am Anfang eines eigenen Batches stehen.
CREATE OR ALTER FUNCTION dbo.fCalc (
    @Wert1 INT,
    @Wert2 INT
)
RETURNS INT
AS
BEGIN
    -- Ziel: Das Produkt zurückgeben.
    -- Wirkung: RETURN liefert die Multiplikation der Eingabewerte.
    -- Achtung: Die Rückgabe muss in einen INT passen.
    RETURN (SELECT @Wert1 * @Wert2);
END;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Rechnungssumme für eine Bestellung vorab berechnen.
-- Wirkung: SUM addiert Menge mal historischen Positionspreis.
-- Achtung: Rabatte fehlen. Ohne passende Positionen liefert SUM NULL.
SELECT SUM(UnitPrice * Quantity)
FROM [Order Details]
WHERE OrderID = 10248;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Rechnungssumme als skalare Funktion bereitstellen.
-- Wirkung: Die Bestellnummer dient als Filter innerhalb des Aggregats.
-- Achtung: Der Rückgabetyp ist MONEY. Bei großen Datenmengen können viele Einzelaufrufe teuer werden.
CREATE OR ALTER FUNCTION dbo.fRngSumme (
    @BestID INT
)
RETURNS MONEY
AS
BEGIN
    -- Ziel: Den Positionswert zurückgeben.
    -- Wirkung: SUM addiert Menge mal Preis für die übergebene Bestellnummer.
    -- Achtung: Ohne passende Positionen liefert SUM NULL.
    RETURN (SELECT SUM(UnitPrice * Quantity)
            FROM [Order Details]
            WHERE OrderID = @BestID);
END;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Summenfunktion mit einer bekannten Bestellung testen.
-- Wirkung: SELECT ruft die Funktion für OrderID 10248 auf.
-- Achtung: Vergleiche das Ergebnis mit der direkten Aggregatabfrage.
SELECT dbo.fRngSumme(10248);

-- Ziel: Bestellungen mit hohem Positionswert finden.
-- Wirkung: Die Funktion liefert die Summe in der Ausgabe und filtert auf Werte über 1000.
-- Achtung: Ein Aufruf in SELECT und WHERE kann mehrfach ausgewertet werden.
SELECT dbo.fRngSumme(OrderID),
       *
FROM Orders
WHERE dbo.fRngSumme(OrderID) > 1000;

-- Ziel: Eine berechnete Spalte für den Positionswert demonstrieren.
-- Wirkung: ALTER TABLE ergänzt die Spalte einmal, wenn sie noch fehlt.
-- Achtung: Das Schema der Übungsdatenbank ändert sich dauerhaft. Der Wert wird über eine Funktion mit
-- Tabellenzugriff ermittelt.
IF COL_LENGTH('dbo.Orders', 'RngSumme') IS NULL
    -- Ziel: Den Positionswert als Spalte verfügbar machen.
    -- Wirkung: Die Spalte ruft die Funktion mit der OrderID auf.
    -- Achtung: Die Anweisung ändert die Tabelle dauerhaft.
    ALTER TABLE dbo.Orders
        ADD RngSumme AS dbo.fRngSumme(OrderID);

-- Ziel: Die Bestellungen mit der neuen Spalte ansehen.
-- Wirkung: SELECT * zeigt auch eine vorhandene berechnete Spalte.
-- Achtung: Die Anzeige kann zusätzliche Funktionsaufrufe verursachen.
SELECT *
FROM Orders;

-- Ziel: IO- und Laufzeitmeldungen aktivieren.
-- Wirkung: SET STATISTICS schaltet Diagnosen für die Sitzung ein.
-- Achtung: Die Werte erscheinen unter Meldungen.
SET STATISTICS IO, TIME ON;

-- Ziel: Die Bestellabfrage mit Diagnose ausführen.
-- Wirkung: SELECT liefert die Bestellungen und erzeugt zusätzliche Statistikmeldungen.
-- Achtung: Cache und gleichzeitige Last können Messungen beeinflussen.
SELECT *
FROM Orders;

-- Ziel: Die Diagnoseeinstellungen nach dem Beispiel zurücksetzen.
-- Wirkung: SET STATISTICS schaltet IO- und Zeitmeldungen wieder aus.
-- Achtung: Die Einstellung gilt für nachfolgende Abfragen in derselben Sitzung.
SET STATISTICS IO, TIME OFF;
