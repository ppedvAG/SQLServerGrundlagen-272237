-- ============================================================
-- Modul M-001 | SQL Server und SSMS
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Datenbankkontext und Serverinformationen prüfen
--   * Erste Abfrage kontrolliert ausführen
--   * Ergebnismengen mit TOP und ORDER BY nachvollziehbar begrenzen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Datenbankkontext prüfen
-- Ziel und Ablauf:
-- DB_NAME() liest den Namen des aktuellen Datenbankkontexts aus.
-- Erwartetes Ergebnis:
-- Im Ergebnis wird genau eine Zeile mit Northwind erwartet.
-- Typischer Stolperstein:
-- Wird USE Northwind nicht ausgeführt, laufen unqualifizierte Objektnamen möglicherweise gegen die falsche Datenbank.
-- Lernpunkt: DB_NAME zeigt den aktuellen Datenbankkontext.
SELECT
    DB_NAME() AS AktuelleDatenbank;
GO

-- ------------------------------------------------------------
-- Demo 2: Serverinformationen
-- Ziel und Ablauf:
-- @@SERVERNAME liefert den registrierten Servernamen; @@VERSION beschreibt Produkt, Edition und Build.
-- Erwartetes Ergebnis:
-- Beide Werte eignen sich zur Dokumentation und Fehlersuche.
-- Typischer Stolperstein:
-- @@VERSION kann sehr lang sein; das ist kein Fehler.
-- Lernpunkt: Die Serverversion ist bei der Fehlersuche hilfreich.
SELECT
    @@SERVERNAME AS Servername,
    @@VERSION AS Version;
GO

-- ------------------------------------------------------------
-- Demo 3: Erste Abfrage
-- Ziel und Ablauf:
-- FROM bestimmt die Datenquelle, SELECT die Ausgabespalten und ORDER BY die Reihenfolge.
-- Erwartetes Ergebnis:
-- TOP (10) liefert nach der Sortierung die ersten zehn Kunden alphabetisch.
-- Typischer Stolperstein:
-- TOP ohne ORDER BY liefert keine fachlich garantierte Auswahl.
-- Lernpunkt: TOP begrenzt die Ergebnismenge.
SELECT TOP (10)
    CustomerID,
    CompanyName
FROM dbo.Customers
ORDER BY CompanyName;
GO
