-- ============================================================
-- M-004 | WHERE und Filterbedingungen
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * WHERE filtert einzelne Zeilen; NULL-Werte benötigen IS NULL/IS NOT NULL.
-- * Prüfe bei Bereichsbedingungen, ob die Grenzen eingeschlossen sein sollen.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Produkte oberhalb eines Preisgrenzwerts
-- ------------------------------------------------------------
-- Gib Produktname und Preis nur für passende Produkte aus.
-- Der Grenzwert selbst gehört nicht zum Ergebnis.
-- Tipp: Vergleich >.

-- ------------------------------------------------------------
-- Aufgabe 2: Kunden aus zwei Ländern
-- ------------------------------------------------------------
-- Zeige Firmenname und Land für Kunden aus Deutschland oder Österreich.
-- Die Länderangaben müssen exakt zu den gespeicherten Werten passen.
-- Tipp: IN.

-- ------------------------------------------------------------
-- Aufgabe 3: Bestellungen ohne Versanddatum
-- ------------------------------------------------------------
-- Ein fehlendes Versanddatum wird als NULL gespeichert.
-- Gib die Bestellnummern der noch nicht versandten Bestellungen aus.
-- Tipp: IS NULL.

-- ------------------------------------------------------------
-- Aufgabe 4: Produkte in einem Preisbereich
-- ------------------------------------------------------------
-- Zeige Produkte mit Preisen von 20 bis 40 einschließlich.
-- Die beiden Grenzen gehören zum gesuchten Bereich.
-- Tipp: BETWEEN.

-- ------------------------------------------------------------
-- Aufgabe 5: Nicht eingestellte Produkte
-- ------------------------------------------------------------
-- Verwende den Statuswert der Spalte Discontinued.
-- Gib zur Kontrolle den Produktnamen aus.
-- Tipp: Discontinued = 0.
