-- ============================================================
-- Modul M-006 | Datentypen und Konvertierung
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Explizite Konvertierungen mit CAST und CONVERT durchführen
--   * Fehlerhafte Eingaben mit TRY_CONVERT abfangen
--   * Zeichen- und Datumsdarstellungen bewusst wählen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: CAST
-- Ziel und Ablauf:
-- CAST macht eine Datentypumwandlung ausdrücklich sichtbar.
-- Erwartetes Ergebnis:
-- decimal(12,2) zeigt zwei Nachkommastellen und ist für exakte Werte geeignet.
-- Typischer Stolperstein:
-- Bei zu kleiner Präzision kann eine Konvertierung fehlschlagen.
-- Lernpunkt: CAST konvertiert explizit.
SELECT
    ProductName,
    CAST(UnitPrice AS decimal(12,2)) AS Preis
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Demo 2: TRY_CONVERT
-- Ziel und Ablauf:
-- TRY_CONVERT liefert bei ungültigen Werten NULL, sofern die angeforderte
-- Konvertierung zwischen Quell- und Zieltyp unterstützt wird.
-- Erwartetes Ergebnis:
-- 123 wird zu 123; abc ergibt NULL.
-- Typischer Stolperstein:
-- NULL kann auch eine echte fehlende Eingabe bedeuten; fachlich unterscheiden.
-- Lernpunkt: TRY_CONVERT gibt bei ungültigen Eingaben NULL zurück.
SELECT
    TRY_CONVERT(int, '123') AS Gueltig,
    TRY_CONVERT(int, 'abc') AS Ungueltig;
GO

-- ------------------------------------------------------------
-- Demo 3: Datum und Zeichenfolge
-- Ziel und Ablauf:
-- CONVERT mit Stil 23 erzeugt yyyy-mm-dd; DATALENGTH misst Bytes.
-- Erwartetes Ergebnis:
-- Das Datum ist sprachunabhängig lesbar; N-Text wird als Unicode behandelt.
-- Typischer Stolperstein:
-- LEN misst Zeichen und ignoriert nachgestellte Leerzeichen, DATALENGTH nicht.
-- Lernpunkt: Stil 23 ergibt yyyy-mm-dd;
-- Unicode belegt mehrere Bytes.
SELECT
    CONVERT(char(10), GETDATE(), 23) AS ISO_Datum,
    DATALENGTH(N'Ä') AS BytesUnicode;
GO
