-- ============================================================
-- M-010 | Unterabfragen
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * Eine skalare Unterabfrage darf nur einen einzelnen Wert liefern.
-- * Bei EXISTS/NOT EXISTS muss die Unterabfrage auf die äußere Zeile bezogen sein.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Produkte über dem Durchschnittspreis
-- ------------------------------------------------------------
-- Vergleiche jeden Preis mit dem Durchschnitt aller Produktpreise.
-- Tipp: Skalare Unterabfrage.

-- ------------------------------------------------------------
-- Aufgabe 2: Kunden mit mindestens einer Bestellung
-- ------------------------------------------------------------
-- Gib jeden passenden Kunden nur einmal aus, auch wenn mehrere Bestellungen
-- vorhanden sind.
-- Tipp: EXISTS.

-- ------------------------------------------------------------
-- Aufgabe 3: Kunden ohne Bestellung
-- ------------------------------------------------------------
-- Suche Kunden, für die keine passende Bestellzeile existiert.
-- Tipp: NOT EXISTS.

-- ------------------------------------------------------------
-- Aufgabe 4: Produkte einer benannten Kategorie
-- ------------------------------------------------------------
-- Ermittle zunächst die Kategorie anhand ihres Namens und verwende die
-- passende CategoryID, um die Produkte zu finden.
-- Tipp: Unterabfrage in WHERE.

-- ------------------------------------------------------------
-- Aufgabe 5: Teuerste Produkte finden
-- ------------------------------------------------------------
-- Ermittle den höchsten UnitPrice und gib alle Produkte mit diesem Preis aus.
-- Bei einem Gleichstand sollen alle passenden Produkte erscheinen.
-- Tipp: MAX in einer Unterabfrage.
