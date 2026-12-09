/*
    Kontrollfluss und CASE

    Einsatz: IF wählt einen Anweisungszweig, WHILE wiederholt Anweisungen und CASE berechnet pro Zeile einen
    Wert.
    Pseudocode: Bedingung bestimmen → Zweige oder Schleifenrumpf formulieren → Fortschritt prüfen → Fälle
    und Grenzwerte testen.
    Tipps: Jede Schleife braucht einen erreichbaren Abbruch. Die Frachtkostenübung verändert eine temporäre
    Kopie und nimmt die Änderungen per ROLLBACK zurück.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Syntaxskizze für eine WHILE-Schleife.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- WHILE
--
--
-- WHILE (BEDINGUNG  )
-- BEGIN
-- BREAK
-- COntinue
-- Code
-- END

-- Ziel: Einen Schleifenzähler auf eins setzen.
-- Wirkung: DECLARE legt den Startwert von @i fest.
-- Achtung: Der Zähler ist nur in diesem Batch sichtbar.
DECLARE @i AS INT = 1;

-- Ziel: Den Startwert der Schleife kontrollieren.
-- Wirkung: SELECT gibt den aktuellen Zähler aus.
-- Achtung: Diese erste Ausgabe gehört noch nicht zur Schleife.
SELECT @i;

-- Ziel: Die Werte eins bis zehn durchlaufen.
-- Wirkung: WHILE prüft die Obergrenze und erhöht den Zähler pro Durchlauf.
-- Achtung: CONTINUE vor der Erhöhung könnte den Fortschritt verhindern.
WHILE @i <= 10
    BEGIN
        -- Ziel: Den aktuellen Schleifenwert anzeigen.
        -- Wirkung: SELECT liefert den Zähler als einzelnes Resultset.
        -- Achtung: Die Ausgabe erfolgt vor der Erhöhung.
        SELECT @i;
        -- Ziel: Den Zähler erhöhen.
        -- Wirkung: Der Wert von @i steigt um eins.
        -- Achtung: Die Erhöhung muss in jedem Durchlauf erreichbar bleiben.
        SET @i += 1;
    END;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: CONTINUE überspringt hier das Inkrement. Bei @i = 5 bliebe die Schleife stehen.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- IF @i=5 continue

-- Ziel: Einen übersprungenen IF-Zweig zeigen.
-- Wirkung: Die konstante Bedingung 1 = 0 ist falsch.
-- Achtung: Ohne ELSE entsteht keine Ergebnismenge.
IF 1 = 0
    -- Ziel: Den ausgeführten Zweig erkennen.
    -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
    -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
    SELECT 100;

-- Ziel: Den Ausgangsstand der Frachtwerte prüfen.
-- Wirkung: SUM und MAX liefern die zwei Kennzahlen der folgenden Übung.
-- Achtung: Beide Aggregate überspringen NULL.
SELECT SUM(Freight),
       MAX(Freight)
FROM Orders;

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #FrachtDemo;

-- Ziel: Die Frachtdaten in eine temporäre Übungstabelle kopieren.
-- Wirkung: SELECT INTO isoliert OrderID und Freight von den Originaldaten.
-- Achtung: Die folgende Transaktion verändert die Kopie.
SELECT OrderID,
       Freight
INTO #FrachtDemo
FROM Orders;

-- Ziel: Die Frachtänderungen für eine Rücknahme kapseln.
-- Wirkung: BEGIN TRANSACTION startet die Übungstransaktion.
-- Achtung: Öffne dafür einen Batch in einer Sitzung ohne laufende Transaktion.
BEGIN TRANSACTION;

-- Ziel: Frachtwerte in 10-Prozent-Schritten erhöhen.
-- Wirkung: WHILE prüft die nächste gerundete Summe und das nächste Maximum vor dem UPDATE.
-- Achtung: EXISTS verlangt mindestens einen steigenden Wert. Dadurch stoppt die Schleife auch bei fehlendem
-- Fortschritt.
WHILE (SELECT SUM(CONVERT(MONEY, Freight * 1.10))
       FROM #FrachtDemo) <= 100000
      AND (SELECT MAX(CONVERT(MONEY, Freight * 1.10))
           FROM #FrachtDemo) <= 1500
      AND EXISTS (SELECT 1
                  FROM #FrachtDemo
                  WHERE CONVERT(MONEY, Freight * 1.10) > Freight)
    BEGIN
        -- Ziel: Den nächsten 10-Prozent-Schritt anwenden.
        -- Wirkung: UPDATE multipliziert jede Fracht in der temporären Kopie mit 1,10.
        -- Achtung: MONEY rundet auf vier Nachkommastellen.
        UPDATE #FrachtDemo
        SET Freight = Freight * 1.10;
        -- Ziel: Den Zwischenstand kontrollieren.
        -- Wirkung: SUM und MAX zeigen die aktuellen Frachtkennzahlen der Kopie.
        -- Achtung: Jeder Durchlauf erzeugt ein Resultset.
        SELECT SUM(Freight),
               MAX(Freight)
        FROM #FrachtDemo;
    END;

-- Ziel: Den Endstand vor der Rücknahme sehen.
-- Wirkung: SELECT liest Summe und Maximum nach dem letzten erlaubten Schleifendurchlauf.
-- Achtung: Die ausgegebenen Werte zeigen den Zustand innerhalb der Transaktion.
SELECT SUM(Freight),
       MAX(Freight)
FROM #FrachtDemo;

-- Ziel: Die Frachtänderungen zurücknehmen.
-- Wirkung: ROLLBACK stellt die Werte der temporären Kopie wieder her.
-- Achtung: Ein ROLLBACK wirkt auch auf eine zuvor bereits geöffnete äußere Transaktion.
ROLLBACK;

-- Ziel: Mehrere Anweisungen in einem IF-Zweig bündeln.
-- Wirkung: BEGIN und END gruppieren die Anweisungen je Zweig.
-- Achtung: In diesem Beispiel wird nur die 100 ausgegeben.
IF 1 = 1
    BEGIN
        -- Ziel: Den ausgeführten Zweig erkennen.
        -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
        -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
        SELECT 100;
    END
ELSE
    BEGIN
        -- Ziel: Den ausgeführten Zweig erkennen.
        -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
        -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
        SELECT 200;
        -- Ziel: Den ausgeführten Zweig erkennen.
        -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
        -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
        SELECT 300;
    END;

-- Ziel: Eine kompakte IF-ELSE-Form zeigen.
-- Wirkung: Die falsche Bedingung führt zur Ausgabe 200.
-- Achtung: Für mehrere Anweisungen je Zweig verwende BEGIN und END.
IF 1 = 0
    -- Ziel: Den ausgeführten Zweig erkennen.
    -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
    -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
    SELECT 100;
ELSE
    -- Ziel: Den ausgeführten Zweig erkennen.
    -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
    -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
    SELECT 200;

-- Ziel: Eine Meldung anhand der Kundenanzahl wählen.
-- Wirkung: Ein skalarer COUNT wird mit der Schwelle 100 verglichen.
-- Achtung: Der ELSE-Zweig greift auch bei genau 100.
IF (SELECT COUNT(*)
    FROM Customers) > 100
    -- Ziel: Den ausgeführten Zweig erkennen.
    -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
    -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
    SELECT 'Es gibt mehr als 100';
ELSE
    -- Ziel: Den ausgeführten Zweig erkennen.
    -- Wirkung: SELECT gibt den Beispielwert oder die Meldung aus.
    -- Achtung: Ein übersprungener Zweig erzeugt kein Resultset.
    SELECT 'Es gibt weniger als 100';

-- Ziel: Eine konstante Typenspalte demonstrieren.
-- Wirkung: Jede Bestellung erhält den Text A in der Ausgabe.
-- Achtung: Erst ein Filter oder CASE macht daraus eine Einteilung.
SELECT *,
       'A'
FROM Orders;

-- Ziel: Frachtkosten über drei Abfragezweige klassifizieren.
-- Wirkung: UNION ALL verbindet die disjunkten Frachtintervalle A, B und C.
-- Achtung: Bestellungen mit NULL-Fracht passen in keinen Zweig.
SELECT CustomerID,
       Freight,
       'A' AS Typ
FROM Orders
WHERE Freight < 100
UNION ALL
SELECT CustomerID,
       Freight,
       'B' AS Typ
FROM Orders
WHERE Freight BETWEEN 100 AND 500
UNION ALL
SELECT CustomerID,
       Freight,
       'C' AS Typ
FROM Orders
WHERE Freight > 500;

-- Ziel: Frachtkosten mit CASE klassifizieren.
-- Wirkung: Die erste zutreffende WHEN-Bedingung bestimmt den Typ. ELSE liefert B.
-- Achtung: Auch NULL-Fracht landet mit dieser Definition im ELSE-Zweig.
SELECT CustomerID,
       Freight,
       CASE
           WHEN Freight < 100 THEN 'A'
           WHEN Freight > 500 THEN 'C'
           ELSE 'B'
       END AS Typ
FROM Orders;

-- Ziel: Sendungen in Länder mit U kennzeichnen.
-- Wirkung: CASE liefert den Text nur bei einem passenden Versandland.
-- Achtung: Ohne ELSE liefert CASE für andere Zeilen NULL.
SELECT CustomerID,
       Freight,
       CASE
           WHEN ShipCountry LIKE 'U%' THEN 'ULänder'
       END
FROM Orders;

-- Ziel: Nur Bestellungen der Klasse A zurückgeben.
-- Wirkung: WHERE begrenzt bereits die Eingabe auf Fracht unter 100. CASE gibt den Typ aus.
-- Achtung: Ein in SELECT definierter Alias ist im selben WHERE nicht verfügbar.
SELECT CustomerID,
       Freight,
       CASE
           WHEN Freight < 100 THEN 'A'
           WHEN Freight > 500 THEN 'C'
           ELSE 'B'
       END AS Typ
FROM Orders
WHERE Freight < 100;
