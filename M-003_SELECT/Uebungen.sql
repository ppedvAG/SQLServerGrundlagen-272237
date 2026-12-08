-- ============================================================
-- M-003 | SELECT, DISTINCT, TOP und Aliase
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * Führe jede Abfrage einzeln aus und kontrolliere Spalten und Reihenfolge.
-- * DISTINCT bezieht sich auf alle in der SELECT-Liste gewählten Spalten.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Firmennamen der Kunden ausgeben
-- ------------------------------------------------------------
-- Gib ausschließlich die Firmennamen aus der Kundentabelle zurück.
-- Tipp: CompanyName.

-- ------------------------------------------------------------
-- Aufgabe 2: Städte ohne doppelte Einträge auflisten
-- ------------------------------------------------------------
-- Jede Stadt soll höchstens einmal erscheinen.
-- Sortiere die Liste für eine leichter prüfbare Ausgabe.
-- Tipp: DISTINCT.

-- ------------------------------------------------------------
-- Aufgabe 3: Günstigste Produkte ermitteln
-- ------------------------------------------------------------
-- Begrenze die Ausgabe auf zehn Produkte und sortiere nach dem Preis.
-- Ergänze bei Bedarf einen zweiten Sortierschlüssel für Preisgleichheit.
-- Tipp: TOP und ASC.

-- ------------------------------------------------------------
-- Aufgabe 4: Ausgabeüberschrift lesbar benennen
-- ------------------------------------------------------------
-- Gib den Produktnamen mit einer passenden deutschen Überschrift aus.
-- Ein Alias ändert nicht den gespeicherten Spaltennamen.
-- Tipp: AS.

-- ------------------------------------------------------------
-- Aufgabe 5: Neueste Bestellungen anzeigen
-- ------------------------------------------------------------
-- Begrenze die Ausgabe auf fünf Bestellungen.
-- Sortiere das neueste Bestelldatum zuerst; beachte mögliche Gleichstände.
-- Tipp: OrderDate DESC.
