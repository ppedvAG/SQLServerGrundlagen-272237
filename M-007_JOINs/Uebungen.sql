-- ============================================================
-- M-007 | JOINs
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * Ordne jeder Tabelle einen kurzen Alias zu und qualifiziere Spaltennamen.
-- * Wähle INNER oder LEFT JOIN anhand der gewünschten Zeilen im Ergebnis.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Bestellungen mit Kundendaten
-- ------------------------------------------------------------
-- Verbinde jede Bestellung mit dem zugehörigen Kunden.
-- Zeige Bestellnummer und Firmenname.
-- Tipp: Verbinde Orders mit Customers.

-- ------------------------------------------------------------
-- Aufgabe 2: Produkte mit ihrer Kategorie
-- ------------------------------------------------------------
-- Gib den Produktnamen und die zugehörige Kategorienbezeichnung aus.
-- Nutze die gemeinsame CategoryID als Verknüpfungsschlüssel.
-- Tipp: Products und Categories.

-- ------------------------------------------------------------
-- Aufgabe 3: Bestellungen je Kunde zählen
-- ------------------------------------------------------------
-- Berücksichtige auch Kunden ohne Bestellungen.
-- Zähle ausschließlich vorhandene Bestellnummern, nicht Ergebniszeilen.
-- Tipp: LEFT JOIN und COUNT.

-- ------------------------------------------------------------
-- Aufgabe 4: Mitarbeiterhierarchie darstellen
-- ------------------------------------------------------------
-- Verwende die Employees-Tabelle sowohl für Mitarbeiter als auch Vorgesetzte.
-- Mitarbeiter ohne Vorgesetzten sollen ebenfalls sichtbar bleiben.
-- Tipp: SELF JOIN.

-- ------------------------------------------------------------
-- Aufgabe 5: Bestellpositionen um Produktnamen ergänzen
-- ------------------------------------------------------------
-- Verbinde die Bestellpositionen mit den Produktdaten.
-- Zeige Bestellnummer, Produktname und bestellte Menge.
-- Tipp: [Order Details] mit Products verbinden.
