-- ============================================================
-- M-001 | SQL Server und SSMS
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * Führe die Aufgaben einzeln aus und prüfe jede Ergebnismenge.
-- * Verwende aussagekräftige Spaltennamen für berechnete Werte.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Aktuellen Datenbankkontext prüfen
-- ------------------------------------------------------------
-- Ermittle den Namen der Datenbank, in der die Abfrage ausgeführt wird.
-- Prüfe, dass der Datenbankkontext auf Northwind gesetzt ist.
-- Tipp: Verwende DB_NAME().

-- ------------------------------------------------------------
-- Aufgabe 2: Informationen zur SQL-Server-Instanz anzeigen
-- ------------------------------------------------------------
-- Gib den registrierten Servernamen und die Versionsinformation aus.
-- Die Versionsinformation kann eine längere Zeichenfolge sein.
-- Tipp: Nutze zwei Systemvariablen.

-- ------------------------------------------------------------
-- Aufgabe 3: Kunden sortiert und begrenzt anzeigen
-- ------------------------------------------------------------
-- Gib fünf Kunden mit Kundencode und Firmennamen alphabetisch aus.
-- Verwende eine Sortierung, damit die Auswahl nachvollziehbar bleibt.
-- Tipp: TOP und ORDER BY kombinieren.

-- ------------------------------------------------------------
-- Aufgabe 4: Anzahl der Kunden ermitteln
-- ------------------------------------------------------------
-- Ermittle eine einzelne Kennzahl für die gesamte Kundentabelle.
-- Überlege, ob du jede Spalte oder alle Zeilen zählen möchtest.
-- Tipp: COUNT(*) verwenden.

-- ------------------------------------------------------------
-- Aufgabe 5: Produktübersicht begrenzen
-- ------------------------------------------------------------
-- Zeige für zehn Produkte den Namen und den Listenpreis.
-- Lege eine Sortierung fest, damit bei erneutem Ausführen dieselben
-- Produkte in derselben Reihenfolge erscheinen.
-- Tipp: Verwende Products.
