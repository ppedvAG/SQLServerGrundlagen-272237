-- ############################################################
-- MODUL M-006
-- DATENTYPEN UND KONVERTIERUNG
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Wert nach DECIMAL konvertieren
-- ------------------------------------------------------------
-- CAST konvertiert einen Ausdruck in einen Datentyp.
--
-- DECIMAL(8,2):
-- 8 = maximale Gesamtanzahl der Dezimalstellen
-- 2 = Anzahl der Nachkommastellen

SELECT
    CAST(42.75 AS decimal(8,2)) AS Wert;
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Ungültige Konvertierung testen
-- ------------------------------------------------------------
-- TRY_CONVERT versucht eine Typkonvertierung.
-- Bei einer ungültigen Zeichenfolge wird NULL geliefert,
-- sofern die angeforderte Konvertierung grundsätzlich
-- unterstützt wird.
--
-- 'abc' lässt sich nicht in INT konvertieren.

SELECT
    TRY_CONVERT(int, 'abc') AS Ergebnis;
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Aktuelles Datum im ISO-Format
-- ------------------------------------------------------------
-- GETDATE() liefert das aktuelle Serverdatum.
-- CONVERT wandelt den Wert in eine Zeichenfolge um.
-- Stil 23 erzeugt yyyy-mm-dd.

SELECT
    CONVERT(char(10), GETDATE(), 23) AS Datum;
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Produktpreise konvertieren
-- ------------------------------------------------------------
-- Die Preise werden als DECIMAL(12,2) ausgegeben.
-- Die gespeicherten Daten werden nicht verändert.

SELECT
    ProductName,
    CAST(UnitPrice AS decimal(12,2)) AS Preis
FROM dbo.Products;
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Länge einer Zeichenfolge ermitteln
-- ------------------------------------------------------------
-- LEN liefert die Anzahl der Zeichen.
-- Abschließende Leerzeichen werden nicht mitgezählt.

SELECT
    LEN('SQL Server') AS Zeichen;
GO
