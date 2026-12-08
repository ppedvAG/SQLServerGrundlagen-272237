-- ############################################################
-- MODUL M-002
-- SELECT UND SYSTEMFUNKTIONEN | MUSTERLÖSUNGEN
-- ############################################################
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Rechenausdrücke ohne FROM
-- ------------------------------------------------------------
SELECT
    200 * 3 AS Multiplikation,
    200 / 10 AS Division,
    2E4 AS Exponentialschreibweise;
GO

-- ------------------------------------------------------------
-- Aufgabe 2: Preis um 19 Prozent erhöhen
-- ------------------------------------------------------------
-- Die Berechnung verändert keine gespeicherten Daten.
SELECT
    ProductName,
    UnitPrice,
    CAST(UnitPrice * 1.19 AS decimal(12,2)) AS PreisMit19Prozent
FROM dbo.Products
ORDER BY ProductName;
GO

-- ------------------------------------------------------------
-- Aufgabe 3: Ganzzahl- und Dezimaldivision
-- ------------------------------------------------------------
SELECT
    5 / 2 AS Ganzzahldivision,
    5.0 / 2 AS Dezimaldivision;
GO
-- 5 / 2 verwendet zwei int-Werte und verwirft den Nachkommaanteil.
-- 5.0 / 2 verwendet einen Dezimalwert und liefert daher 2.5.

-- ------------------------------------------------------------
-- Aufgabe 4: Bestandteile des 02.12.2026
-- ------------------------------------------------------------
DECLARE @Datum date = DATEFROMPARTS(2026, 12, 2);
SELECT
    @Datum AS Datum,
    DATEPART(year, @Datum) AS Jahr,
    DATEPART(quarter, @Datum) AS Quartal,
    DATEPART(month, @Datum) AS Monat,
    DATEPART(day, @Datum) AS Tag,
    DATENAME(weekday, @Datum) AS Wochentag;
GO

-- ------------------------------------------------------------
-- Aufgabe 5: Aktuelles Datum, Quartal und vor 100 Tagen
-- ------------------------------------------------------------
SELECT
    GETDATE() AS AktuellesServerdatum,
    DATEPART(quarter, GETDATE()) AS AktuellesQuartal,
    DATEADD(day, -100, GETDATE()) AS Vor100Tagen;
GO

-- ------------------------------------------------------------
-- Aufgabe 6: DATEDIFF in beiden Richtungen
-- ------------------------------------------------------------
DECLARE @Jahresanfang date = DATEFROMPARTS(2026, 1, 1);
DECLARE @JahresendeBeispiel date = DATEFROMPARTS(2026, 12, 12);
SELECT
    DATEDIFF(day, @Jahresanfang, @JahresendeBeispiel) AS DifferenzVorwaerts,
    DATEDIFF(day, @JahresendeBeispiel, @Jahresanfang) AS DifferenzRueckwaerts;
GO

-- ------------------------------------------------------------
-- Aufgabe 7: Wochentag und Stunden seit der Geburt
-- ------------------------------------------------------------
-- Beispielwerte bitte durch das eigene Geburtsdatum ersetzen.
DECLARE @Geburt datetime2(3) = DATETIME2FROMPARTS(1997, 3, 12, 23, 56, 1, 876, 3);
SELECT
    @Geburt AS Geburtszeitpunkt,
    DATENAME(weekday, @Geburt) AS Wochentag,
    DATEDIFF(hour, @Geburt, SYSDATETIME()) AS StundenSeitGeburt;
GO

-- ------------------------------------------------------------
-- Aufgabe 8: Tage seit der ersten bemannten Mondlandung
-- ------------------------------------------------------------
DECLARE @Mondlandung date = DATEFROMPARTS(1969, 7, 20);
SELECT DATEDIFF(day, @Mondlandung, GETDATE()) AS TageSeitMondlandung;
GO

-- ------------------------------------------------------------
-- Aufgabe 9: Leerzeichen, LEN und DATALENGTH
-- ------------------------------------------------------------
DECLARE @Name varchar(30) = '   Otto   ';
SELECT
    @Name AS Original,
    LTRIM(@Name) AS LinksBereinigt,
    RTRIM(@Name) AS RechtsBereinigt,
    TRIM(@Name) AS BeidseitigBereinigt,
    LEN(@Name) AS ZeichenBisZumLetztenNichtleerzeichen,
    DATALENGTH(@Name) AS GespeicherteBytes;
GO

-- ------------------------------------------------------------
-- Aufgabe 10: Text zerlegen und ersetzen
-- ------------------------------------------------------------
DECLARE @Text varchar(20) = 'abcdefgh';
SELECT
    LEFT(@Text, 3) AS ErsteDrei,
    RIGHT(@Text, 3) AS LetzteDrei,
    SUBSTRING(@Text, 2, 4) AS Position2Laenge4,
    STUFF(@Text, 2, 4, 'X') AS Ersetzt;
GO

-- ------------------------------------------------------------
-- Aufgabe 11: Telefonnummern maskieren
-- ------------------------------------------------------------
DECLARE @Telefon1 varchar(30) = '08677-9889454';
DECLARE @Telefon2 varchar(30) = '0175435';
SELECT LEFT(@Telefon1, LEN(@Telefon1) - 3) + 'xxx' AS Maskiert
UNION ALL
SELECT LEFT(@Telefon2, LEN(@Telefon2) - 3) + 'xxx';
GO

-- Alternative für einen Einzelwert:
DECLARE @Telefon varchar(30) = '08677-9889454';
SELECT STUFF(@Telefon, LEN(@Telefon) - 2, 3, 'xxx') AS MaskiertMitStuff;
GO

-- ------------------------------------------------------------
-- Aufgabe 12: Text und Zahl sicher verketten
-- ------------------------------------------------------------
SELECT
    'A' + CONVERT(varchar(50), 2) AS MitConvert,
    CONCAT('A', 2) AS MitConcat;
GO
-- SELECT 'A' + 2 schlägt fehl, weil int eine höhere Datentyp-Priorität
-- als varchar besitzt und SQL Server deshalb 'A' nach int konvertieren will.

-- ------------------------------------------------------------
-- Aufgabe 13: Produktkennzahlen
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS AnzahlProdukte,
    MIN(UnitPrice) AS NiedrigsterPreis,
    MAX(UnitPrice) AS HoechsterPreis,
    CAST(AVG(UnitPrice) AS decimal(12,2)) AS Durchschnittspreis
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Aufgabe 14: Explizite Datentypen
-- ------------------------------------------------------------
SELECT
    CAST(203.50 AS decimal(5,2)) AS ExakteDezimalzahl,
    CAST(N'Otto' AS nvarchar(50)) AS UnicodeText,
    DATETIME2FROMPARTS(2026, 12, 2, 23, 56, 1, 876, 3) AS Zeitstempel;
GO
