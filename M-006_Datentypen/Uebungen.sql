-- ============================================================
-- M-006 | Datentypen und Konvertierung
-- Übungsaufgaben ohne Musterlösungen
-- ============================================================
--
-- Hinweise zur Bearbeitung:
-- * Northwind muss auf der verwendeten SQL-Server-Instanz vorhanden sein.
-- * Verwende exakte Dezimaltypen für Geldbeträge statt Gleitkommatypen.
-- * TRY_CONVERT liefert bei ungültigen Werten NULL, sofern die Konvertierung
--   zwischen Quell- und Zieltyp unterstützt wird.
--
USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Dezimalwert mit festgelegter Genauigkeit ausgeben
-- ------------------------------------------------------------
-- Konvertiere 42.75 in einen Dezimaltyp mit acht Stellen insgesamt,
-- davon zwei Nachkommastellen.
-- Tipp: CAST.

-- ------------------------------------------------------------
-- Aufgabe 2: Ungültige Eingabe sicher konvertieren
-- ------------------------------------------------------------
-- Versuche, den Text abc als ganze Zahl auszuwerten.
-- Beobachte, wie die Funktion mit der ungültigen Eingabe umgeht.
-- Tipp: TRY_CONVERT.

-- ------------------------------------------------------------
-- Aufgabe 3: Datumswert sprachunabhängig darstellen
-- ------------------------------------------------------------
-- Gib das aktuelle Serverdatum in der Form Jahr-Monat-Tag aus.
-- Tipp: CONVERT mit Stil 23.

-- ------------------------------------------------------------
-- Aufgabe 4: Produktpreise präzise ausgeben
-- ------------------------------------------------------------
-- Gib Produktnamen und Preise mit zwei Dezimalstellen aus.
-- Die Abfrage soll keine gespeicherten Produktdaten verändern.
-- Tipp: CAST.

-- ------------------------------------------------------------
-- Aufgabe 5: Länge eines Textwerts bestimmen
-- ------------------------------------------------------------
-- Ermittle die Anzahl der Zeichen in SQL Server.
-- Berücksichtige, dass LEN abschließende Leerzeichen nicht mitzählt.
-- Tipp: LEN.
