-- ============================================================
-- M-008 | Aggregatfunktionen, GROUP BY und HAVING
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * Aggregatfunktionen fassen mehrere Zeilen zu Kennzahlen zusammen.
-- * WHERE filtert Zeilen vor der Gruppierung; HAVING filtert Gruppen danach.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Anzahl der Produkte bestimmen
-- ------------------------------------------------------------
-- Gib eine einzelne Kennzahl für alle Zeilen in dbo.Products aus.
-- Tipp: COUNT(*).

-- ------------------------------------------------------------
-- Aufgabe 2: Durchschnittspreis bestimmen
-- ------------------------------------------------------------
-- Berechne den arithmetischen Mittelwert der Produktpreise.
-- Beachte, dass AVG fehlende Preiswerte nicht berücksichtigt.
-- Tipp: AVG.

-- ------------------------------------------------------------
-- Aufgabe 3: Produkte pro Kategorie zählen
-- ------------------------------------------------------------
-- Gib für jede CategoryID die Anzahl der zugehörigen Produkte aus.
-- Tipp: GROUP BY.

-- ------------------------------------------------------------
-- Aufgabe 4: Gruppen nach Mindestanzahl filtern
-- ------------------------------------------------------------
-- Zeige nur Kategorien, deren Produktanzahl mindestens zehn beträgt.
-- Eine Bedingung auf das Aggregat gehört zur Gruppenfilterung.
-- Tipp: HAVING.

-- ------------------------------------------------------------
-- Aufgabe 5: Gesamtbestellmenge pro Produkt berechnen
-- ------------------------------------------------------------
-- Fasse die Quantity-Werte aller Bestellpositionen je Produkt zusammen.
-- Gib den Produktcode und die resultierende Gesamtmenge aus.
-- Tipp: SUM(Quantity).
