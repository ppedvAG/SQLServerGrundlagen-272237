-- ============================================================
-- Modul M-002 | SELECT und Systemfunktionen
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- ============================================================
-- Lernziele:
--   1. SELECT sowohl mit als auch ohne FROM einsetzen.
--   2. Datumsbestandteile lesen und Datumswerte berechnen.
--   3. Text bereinigen, zerlegen, ersetzen und maskieren.
--   4. Berechnungen, Aggregate und Typkonvertierungen sicher nutzen.
--
-- Durchführung:
--   * Jeden Demoabschnitt einzeln markieren und ausführen.
--   * Ergebnisse gemeinsam mit den Kommentaren vergleichen.
--   * Dynamische Beispiele mit GETDATE() ändern sich bei jedem Termin.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: SELECT ohne Tabelle und mit Tabelle
-- ------------------------------------------------------------
-- SELECT kann konstante Werte oder Ausdrücke direkt berechnen.
-- Dafür ist keine FROM-Klausel erforderlich.
SELECT
    N'SQL Server' AS Produkt,
    200 * 3 AS Multiplikation,
    200 / 10 AS Division,
    2E4 AS Exponentialschreibweise;
GO

-- Mit FROM wird derselbe Mechanismus auf jede Tabellenzeile angewendet.
-- Der gespeicherte UnitPrice wird nicht verändert; berechnet wird nur
-- eine zusätzliche Ausgabespalte.
SELECT TOP (10)
    ProductName AS Produkt,
    UnitPrice AS Nettopreis,
    CAST(UnitPrice * 1.19 AS decimal(12,2)) AS Bruttopreis
FROM dbo.Products
ORDER BY ProductName;
GO

-- Typischer Stolperstein: Ganzzahldivision.
-- 5 / 2 ergibt 2, weil beide Operanden int sind.
-- Sobald ein Operand eine Dezimalzahl ist, bleibt der Nachkommaanteil.
SELECT
    5 / 2 AS Ganzzahldivision,
    5.0 / 2 AS Dezimaldivision;
GO

-- ------------------------------------------------------------
-- Demo 2: Datumsbestandteile mit DATEPART, YEAR und DATENAME
-- ------------------------------------------------------------
-- Datumszeichenfolgen im Format dd.mm.yyyy sind sprachabhängig.
-- CONVERT(date, ..., 104) interpretiert ausdrücklich das deutsche Format.
DECLARE @Beispieldatum date = CONVERT(date, '02.12.2026', 104);

SELECT
    @Beispieldatum AS Beispieldatum,
    DATEPART(year, @Beispieldatum) AS JahrMitDatepart,
    YEAR(@Beispieldatum) AS JahrMitYear,
    DATEPART(quarter, @Beispieldatum) AS Quartal,
    DATEPART(month, @Beispieldatum) AS Monat,
    DATEPART(day, @Beispieldatum) AS Tag,
    DATEPART(weekday, @Beispieldatum) AS WochentagNummer,
    DATENAME(weekday, @Beispieldatum) AS WochentagName;
GO

-- GETDATE() liefert Datum und Uhrzeit des SQL-Servers.
-- Das ist nicht zwingend die Uhrzeit des SSMS-Clients.
SELECT
    GETDATE() AS AktuellesServerdatum,
    DATEPART(quarter, GETDATE()) AS AktuellesQuartal,
    CONVERT(date, GETDATE()) AS NurDatum,
    CONVERT(time(0), GETDATE()) AS NurUhrzeit;
GO

-- Hinweis: DATEPART(weekday, ...) hängt von SET DATEFIRST ab.
-- DATENAME hängt zusätzlich von der eingestellten Sprache ab.
SELECT
    @@LANGUAGE AS AktuelleSprache,
    @@DATEFIRST AS ErsterWochentag;
GO

-- ------------------------------------------------------------
-- Demo 3: Datumswerte mit DATEADD und DATEDIFF berechnen
-- ------------------------------------------------------------
DECLARE @Startdatum date = DATEFROMPARTS(2026, 12, 12);

SELECT
    @Startdatum AS Startdatum,
    DATEADD(day, 69, @Startdatum) AS Plus69Tage,
    DATEADD(day, -100, GETDATE()) AS Vor100Tagen,
    DATEDIFF(day, DATEFROMPARTS(2026, 1, 1), @Startdatum) AS TageSeitJahresbeginn,
    DATEDIFF(day, @Startdatum, DATEFROMPARTS(2026, 1, 1)) AS DifferenzRueckwaerts;
GO

-- Praxisbeispiele für den Unterricht.
-- Das Geburtsdatum kann hier ersetzt werden.
DECLARE @Geburt datetime2(3) = DATETIME2FROMPARTS(1997, 3, 12, 23, 56, 1, 876, 3);
DECLARE @Mondlandung date = DATEFROMPARTS(1969, 7, 20);

SELECT
    @Geburt AS BeispielGeburt,
    DATENAME(weekday, @Geburt) AS WochentagDerGeburt,
    DATEDIFF(hour, @Geburt, SYSDATETIME()) AS StundenSeitGeburt,
    DATEDIFF(day, @Mondlandung, GETDATE()) AS TageSeitErsterMondlandung;
GO

-- DATEDIFF zählt überschrittene Intervallgrenzen. Bei exakten
-- Altersberechnungen ist daher zusätzliche Logik erforderlich.

-- ------------------------------------------------------------
-- Demo 4: Text bereinigen sowie Länge und Speicherbedarf prüfen
-- ------------------------------------------------------------
SELECT
    LTRIM('   ot to') AS LinksBereinigt,
    RTRIM('otto   ') AS RechtsBereinigt,
    TRIM('   otto   ') AS BeidseitigBereinigt,
    LEN('otto   ') AS ZeichenOhneNachlaufendeLeerzeichen,
    DATALENGTH('otto   ') AS BytesMitLeerzeichen,
    DATALENGTH(N'otto   ') AS BytesUnicode;
GO

-- LEN zählt Zeichen und ignoriert nachgestellte Leerzeichen.
-- DATALENGTH zählt Bytes und berücksichtigt auch diese Leerzeichen.
-- Bei nvarchar benötigt ein Zeichen in der Regel zwei Bytes.

-- ------------------------------------------------------------
-- Demo 5: LEFT, RIGHT, SUBSTRING, STUFF und REVERSE
-- ------------------------------------------------------------
DECLARE @Text varchar(20) = 'abcdefgh';

SELECT
    LEFT(@Text, 3) AS ErsteDreiZeichen,
    RIGHT(@Text, 3) AS LetzteDreiZeichen,
    SUBSTRING(@Text, 2, 4) AS AbPosition2VierZeichen,
    STUFF(@Text, 2, 4, 'X') AS VierZeichenErsetzt,
    REVERSE(@Text) AS Rueckwaerts;
GO

-- SQL Server zählt Zeichenpositionen ab 1, nicht ab 0.
-- SUBSTRING('abcdefgh', 2, 4) liefert daher 'bcde'.

-- ------------------------------------------------------------
-- Demo 6: Telefonnummern maskieren
-- ------------------------------------------------------------
DECLARE @Telefon1 varchar(30) = '08677-9889454';
DECLARE @Telefon2 varchar(30) = '0175435';
DECLARE @SichtbareEndzeichen int = 3;

-- Variante A: Alle Zeichen bis auf die letzten drei behalten.
SELECT
    @Telefon1 AS Original,
    LEFT(@Telefon1, LEN(@Telefon1) - @SichtbareEndzeichen) + 'xxx' AS Maskiert
UNION ALL
SELECT
    @Telefon2,
    LEFT(@Telefon2, LEN(@Telefon2) - @SichtbareEndzeichen) + 'xxx';
GO

-- Variante B: Mit STUFF direkt die letzten drei Zeichen ersetzen.
DECLARE @Telefon varchar(30) = '08677-9889454';

SELECT
    STUFF(@Telefon, LEN(@Telefon) - 2, 3, 'xxx') AS MaskiertMitStuff;
GO

-- Für Unicode-Texte LEN statt DATALENGTH zur Positionsberechnung nutzen,
-- weil DATALENGTH Bytes und nicht Zeichen misst.

-- ------------------------------------------------------------
-- Demo 7: Zeichenfolgen verketten und Datentypen beachten
-- ------------------------------------------------------------
SELECT
    'A' + 'B' AS TextPlusText,
    'A' + '2' AS ZweiZeichenfolgen,
    'A' + CONVERT(varchar(50), 2) AS ExpliziteKonvertierung,
    CONCAT('A', 2, NULL, 'B') AS SichereVerkettung;
GO

-- Die folgenden Ausdrücke würden wegen Datentyp-Prioritäten fehlschlagen:
-- SELECT 2 + 'A';
-- SELECT 'A' + 2;
-- SQL Server versucht dabei, 'A' nach int zu konvertieren.
-- CONCAT konvertiert Argumente selbst und behandelt NULL als leeren Text.

-- ------------------------------------------------------------
-- Demo 8: Aggregatfunktionen und berechnete Kennzahlen
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS AnzahlProdukte,
    MIN(UnitPrice) AS NiedrigsterPreis,
    MAX(UnitPrice) AS HoechsterPreis,
    CAST(AVG(UnitPrice) AS decimal(12,2)) AS Durchschnittspreis,
    CAST(SUM(UnitPrice) AS decimal(12,2)) AS SummeDerListenpreise
FROM dbo.Products;
GO

-- Aggregatfunktionen fassen viele Zeilen zu Kennzahlen zusammen.
-- Außer COUNT(*) ignorieren die Funktionen NULL-Werte.

-- ------------------------------------------------------------
-- Demo 9: Kurzer Überblick wichtiger Datentypen
-- ------------------------------------------------------------
-- varchar(n)       variable Nicht-Unicode-Zeichenfolge
-- char(n)          feste Länge; wird bis n mit Leerzeichen aufgefüllt
-- nvarchar(n)      variable Unicode-Zeichenfolge
-- nchar(n)         feste Unicode-Zeichenfolge
-- int              ganze Zahl von ca. -2,1 bis +2,1 Milliarden
-- decimal(p,s)     exakte Zahl; p = Gesamtstellen, s = Nachkommastellen
-- date/time        Datum beziehungsweise Uhrzeit
-- datetime2(p)     Datum und Uhrzeit mit einstellbarer Genauigkeit
-- datetimeoffset   datetime2 plus Zeitzonenoffset
-- float            näherungsweise Gleitkommazahl; nicht für Geldbeträge
-- xml              XML-Datentyp
-- geography        geodätische Koordinaten auf der Erde
-- geometry         planare geometrische Daten
--
-- JSON wird in SQL Server-Versionen ohne nativen JSON-Datentyp meist in
-- nvarchar gespeichert und mit JSON-Funktionen verarbeitet. Die genaue
-- Unterstützung hängt von der eingesetzten SQL-Server-Version ab.
SELECT
    CAST(203.50 AS decimal(5,2)) AS ExakteDezimalzahl,
    CAST(N'Otto' AS nvarchar(50)) AS UnicodeText,
    CAST('2026-12-02T23:56:01.876' AS datetime2(3)) AS Zeitstempel;
GO
