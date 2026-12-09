-- ============================================================
-- M-005 | LIKE und Wildcards
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * LIKE sucht nach Mustern: % steht für beliebig viele, _ für genau ein Zeichen.
-- * Groß-/Kleinschreibung hängt von der Collation der Datenbank ab.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Firmennamen nach Anfangsbuchstaben filtern
-- ------------------------------------------------------------
-- Gib die Firmennamen aus, deren erstes Zeichen B ist.
-- Tipp: LIKE 'B%'.

-- ------------------------------------------------------------
-- Aufgabe 2: Städtenamen nach Endzeichen filtern
-- ------------------------------------------------------------
-- Jede Stadt soll auf n enden. Vermeide doppelte Städtenamen.
-- Tipp: LIKE '%n'.

-- ------------------------------------------------------------
-- Aufgabe 3: Produktnamen nach Teilzeichenfolge filtern
-- ------------------------------------------------------------
-- Finde Produktnamen, in denen die Zeichen ch an beliebiger Position vorkommen.
-- Tipp: LIKE '%ch%'.

-- ------------------------------------------------------------
-- Aufgabe 4: Kundencodes nach Präfix filtern
-- ------------------------------------------------------------
-- Gib die Kundencodes aus, deren erstes Zeichen A ist.
-- Tipp: LIKE 'A%'.

-- ------------------------------------------------------------
-- Aufgabe 5: Namen anhand einer Zeichenklasse filtern
-- ------------------------------------------------------------
-- Das erste Zeichen soll A, B oder C sein; weitere Zeichen sind beliebig.
-- Tipp: LIKE '[A-C]%'.
