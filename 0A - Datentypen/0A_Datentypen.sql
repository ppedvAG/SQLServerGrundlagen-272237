/*
    Datentypen

    Einsatz: Datentypen legen fest, welche Werte gespeichert und wie sie verglichen oder berechnet werden
    können.
    Pseudocode: Wertebereich ermitteln → Länge, Präzision und NULL-Zulässigkeit festlegen → Grenzwerte
    testen.
    Tipps: Verwende NVARCHAR und N-Literale für Unicode, DECIMAL für exakte Dezimalwerte und DATETIME2 für
    neue Zeitstempel mit Uhrzeit. VARCHAR-Längen zählen Bytes, NVARCHAR-Längen UTF-16-Codeeinheiten.
*/

-- CHAR und NCHAR haben feste, VARCHAR und NVARCHAR variable Länge.
-- DATALENGTH zählt Bytes. LEN zählt Zeichen ohne nachgestellte Leerzeichen.
-- VARCHAR(n) erlaubt bis zu 8.000 Bytes, NVARCHAR(n) bis zu 4.000 UTF-16-Codeeinheiten.
-- Für längere Texte VARCHAR(MAX) oder NVARCHAR(MAX) verwenden. TEXT ist veraltet.

-- TINYINT umfasst 0 bis 255. SMALLINT, INT und BIGINT sind vorzeichenbehaftet.
-- BIT erlaubt 0, 1 und bei nullable Spalten NULL. DECIMAL(p,s) definiert
-- die Gesamtzahl p der Ziffern und die Anzahl s der Nachkommastellen.
-- FLOAT ist approximativ. MONEY verwendet vier Nachkommastellen.

-- DATE enthält ein Datum, TIME eine Uhrzeit. DATETIME2 kombiniert beides und
-- erlaubt bis zu sieben Nachkommastellen für Sekunden. SMALLDATETIME rundet auf Minuten.
-- Für Daten mit Zeitzonenoffset gibt es DATETIMEOFFSET.

-- BINARY und VARBINARY speichern Bytes. XML, GEOMETRY und GEOGRAPHY bilden Spezialfälle.
-- JSON-Funktionen können Text verarbeiten. Native JSON- und VECTOR-Typen setzen
-- eine unterstützende SQL-Server-Version bzw. Plattform voraus.
