-- ============================================================
-- Modul M-005 | LIKE und Wildcards
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Mit Prozentzeichen nach beliebig vielen Zeichen suchen
--   * Mit Unterstrich genau ein Zeichen abbilden
--   * Zeichenklassen und Bereiche gezielt einsetzen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Präfixsuche
-- Ziel und Ablauf:
-- Das Prozentzeichen steht in LIKE für null bis beliebig viele Zeichen.
-- Erwartetes Ergebnis:
-- Gefunden werden Firmennamen, die mit A beginnen.
-- Typischer Stolperstein:
-- Ob Groß- und Kleinschreibung unterschieden wird, hängt von der Collation ab.
-- Lernpunkt: % steht für beliebig viele Zeichen.
SELECT CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE 'A%';
GO

-- ------------------------------------------------------------
-- Demo 2: Ein Zeichen
-- Ziel und Ablauf:
-- Jeder Unterstrich steht für genau ein Zeichen.
-- Erwartetes Ergebnis:
-- A gefolgt von vier Unterstrichen beschreibt fünfstellige Kundencodes mit A am Anfang.
-- Typischer Stolperstein:
-- Ein literaler Unterstrich muss maskiert oder als [_] geschrieben werden.
-- Lernpunkt: _ steht für genau ein Zeichen.
SELECT CustomerID
FROM dbo.Customers
WHERE CustomerID LIKE 'A____';
GO

-- ------------------------------------------------------------
-- Demo 3: Zeichenbereich
-- Ziel und Ablauf:
-- [A-C] erlaubt an der ersten Position A, B oder C.
-- Erwartetes Ergebnis:
-- Die übrigen Zeichen werden durch Prozent freigegeben.
-- Typischer Stolperstein:
-- Zeichenklassen sind SQL-Server-spezifisch und nicht in jedem DBMS gleich.
-- Lernpunkt: Klammern definieren eine Zeichenklasse.
SELECT CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE '[A-C]%';
GO

-- ------------------------------------------------------------
-- Weitere Beispiele: Zeichenmuster
-- ------------------------------------------------------------
-- IN prüft vollständige Werte und interpretiert keine Wildcards.
-- Für Präfixe mit Wildcards muss LIKE verwendet werden.
SELECT *
FROM dbo.Customers
WHERE Country LIKE 'U%'
   OR Country LIKE 'I%'
   OR Country LIKE 'G%';
GO

-- [uig] bezeichnet genau ein Zeichen aus dieser Zeichenmenge.
SELECT *
FROM dbo.Customers
WHERE Country LIKE '[UIG]%';
GO

-- Prozentzeichen als literales Zeichen suchen: [%].
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE '%[%]%';
GO

-- Ein literales Apostroph wird in einer Zeichenfolge verdoppelt.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE '%''%';
GO

-- Zeichenklassen können einzelne Zeichen oder Bereiche beschreiben:
-- [0-5] steht für eine Ziffer von 0 bis 5.
-- [a-e] steht für einen Buchstaben von a bis e.
-- Unterstrich steht für genau ein beliebiges Zeichen.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE '%A__';
GO

-- Beispiel einer PIN-Spalte, die als Zeichenfolge gespeichert ist.
-- Bei einer Zahlenspalte gingen führende Nullen verloren.
-- Die folgende Tabelle "Kunde" ist ein Unterrichtsbeispiel und muss
-- in der verwendeten Datenbank vorhanden sein.
SELECT *
FROM dbo.Kunde
WHERE PIN NOT LIKE '[0-9][0-9][0-9][0-9]';
GO

-- Soundex ordnet ähnlich klingenden Namen phonetische Codes zu.
SELECT
    SOUNDEX('Meier') AS Meier,
    SOUNDEX('Maier') AS Maier,
    SOUNDEX('Mayr') AS Mayr;
GO

-- Zeichenbereiche lassen sich im SQL-Server-Muster kombinieren.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE '[a-ds-u]%[yz]%n_[klmo]';
GO

-- Dasselbe Muster auf zwei Bedingungen verteilt.
SELECT *
FROM dbo.Customers
WHERE CompanyName LIKE '[a-ds-u]%'
  AND CompanyName LIKE '%[yz]%n_[klmo]';
GO
