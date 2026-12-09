/*
    Zeilen filtern mit WHERE

    Einsatz: Eine WHERE-Klausel begrenzt die Zeilen einer Abfrage anhand von Zahlen, Datumswerten oder
    Textmustern.
    Pseudocode: Tabelle wählen → Bedingungen formulieren → AND und OR gruppieren → Treffer kontrollieren.
    Tipps: WHERE behält nur TRUE. Für NULL nutze IS NULL. LIKE verwendet %, _ und Zeichenklassen. Ein
    führendes % erschwert oft Indexsuchen.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Unvollständige Syntaxskizze mit Platzhaltern.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select *
-- from tabelle
-- where
-- order by

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Übersicht über Vergleichsoperatoren und Platzhalter.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- =
-- <
-- >
-- >=
-- <=
-- <>     !=
-- between
-- in
-- like -- einzige, was Wildcards kennt
--
--
-- Wildcards: % steht für viele beliebige Zeichen .. auch 0

-- Ziel: Bestellungen mit Fracht unter 10 finden.
-- Wirkung: Der strikte Vergleich filtert 10 und höhere Werte heraus.
-- Achtung: NULL erfüllt die Bedingung nicht.
SELECT *
FROM Orders
WHERE Freight < 10;

-- Ziel: Bestellungen ab 500 Fracht finden.
-- Wirkung: >= schließt den Grenzwert 500 ein.
-- Achtung: Für eine strikt höhere Fracht wäre > erforderlich.
SELECT *
FROM Orders
WHERE Freight >= 500;

-- Ziel: Bestellungen mit einer Fracht ungleich 500 finden.
-- Wirkung: Der Vergleich liefert die passenden Zeilen.
-- Achtung: Für ihre Anzahl wäre COUNT(*) nötig. NULL wird vom Vergleich ausgeschlossen.
SELECT *
FROM Orders
WHERE Freight != 500;

-- Ziel: Die Kundendaten vor der Mustersuche ansehen.
-- Wirkung: Die Abfrage liest alle Kundenspalten.
-- Achtung: Ohne WHERE findet keine Zeilenfilterung statt.
SELECT *
FROM Customers;

-- Ziel: Firmennamen mit A am Anfang suchen.
-- Wirkung: Das Prozentzeichen steht für null oder mehr Folgezeichen.
-- Achtung: Die Kollation bestimmt, ob auch kleines a passt.
SELECT *
FROM Customers
WHERE CompanyName LIKE 'A%';

-- Ziel: Firmennamen mit y am Ende suchen.
-- Wirkung: Das Muster ankert den Buchstaben am Ende.
-- Achtung: Das führende Prozentzeichen verhindert häufig eine gezielte Indexsuche.
SELECT *
FROM Customers
WHERE CompanyName LIKE '%y';

-- Ziel: Namen mit B am Anfang und L am Ende finden.
-- Wirkung: Zwischen den Buchstaben lässt LIKE beliebig viele Zeichen zu.
-- Achtung: Auch BL erfüllt das Muster.
SELECT *
FROM Customers
WHERE CompanyName LIKE 'B%L';

-- Ziel: Namen mit Anfang C, enthaltenem y und Ende e finden.
-- Wirkung: Die beiden Platzhalter erlauben Text vor und nach y.
-- Achtung: Die Reihenfolge der festen Zeichen ist vorgegeben.
SELECT *
FROM Customers
WHERE CompanyName LIKE 'C%y%e';

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Nach AND braucht der zweite Vergleich einen linken Operanden.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from orders
-- where freight >= 10 and <= 100

-- Ziel: Frachtwerte im geschlossenen Bereich prüfen.
-- Wirkung: Zwei vollständige Vergleiche werden mit AND kombiniert.
-- Achtung: Die Frachtspalte muss in beiden Vergleichen stehen.
SELECT *
FROM Orders
WHERE Freight >= 10
      AND Freight <= 100;

-- Ziel: Denselben Frachtbereich mit BETWEEN formulieren.
-- Wirkung: BETWEEN prüft beide Grenzen einschließlich.
-- Achtung: Bei Datumswerten kann eine inklusive Obergrenze um Mitternacht Teile des letzten Tages
-- auslassen.
SELECT *
FROM Orders
WHERE Freight BETWEEN 10 AND 100;

-- Ziel: Kundenkennungen vor D suchen.
-- Wirkung: Der Textvergleich folgt der Sortierordnung der Kollation.
-- Achtung: Ein lexikalischer Vergleich entspricht keinem Zahlenvergleich.
SELECT *
FROM Customers
WHERE CustomerID < 'D';

-- Ziel: Bestellungen vor 1998 absteigend anzeigen.
-- Wirkung: Der Filter setzt den Jahresbeginn 1998 als exklusive Obergrenze.
-- Achtung: Das Literal YYYYMMDD vermeidet sprachabhängige Datumsinterpretation.
SELECT *
FROM Orders
WHERE OrderDate < '19980101'
ORDER BY OrderDate DESC;

-- Ziel: Kunden aus UK und USA auswählen.
-- Wirkung: Eine der beiden Gleichheitsbedingungen genügt.
-- Achtung: NULL erfüllt keine der Bedingungen.
SELECT *
FROM Customers
WHERE Country = 'UK'
      OR Country = 'USA';

-- Ziel: Günstige Bestellungen von Kunden mit A-Kennung finden.
-- Wirkung: Frachtgrenze und Präfix müssen zugleich passen.
-- Achtung: Freight = 100 liegt außerhalb des Filters.
SELECT *
FROM Orders
WHERE Freight < 100
      AND CustomerID LIKE 'A%';

-- Ziel: Die Frachtgrenze für beide Alternativen anwenden.
-- Wirkung: Klammern fassen Kundenkennung mit U und Versandland UK zusammen.
-- Achtung: Das Versandland ist davon unabhängig, wo der Kunde seinen Sitz hat.
SELECT *
FROM Orders
WHERE Freight < 50
      AND (CustomerID LIKE '%U%'
           OR ShipCountry = 'UK');

-- Ziel: Die Priorität von AND gegenüber OR sehen.
-- Wirkung: Jede UK-Zeile passt. Andere Zeilen brauchen niedrige Fracht und U in der Kennung.
-- Achtung: Diese Abfrage kann mehr Treffer liefern als die geklammerte Variante.
SELECT *
FROM Orders
WHERE ShipCountry = 'UK'
      OR Freight < 50
         AND CustomerID LIKE '%U%';

-- Ziel: Vier Länder über OR auswählen.
-- Wirkung: Jede Zeile wird mit vier Länderwerten verglichen.
-- Achtung: Alle Vergleiche beziehen sich auf dieselbe Spalte.
SELECT *
FROM Customers
WHERE Country = 'UK'
      OR Country = 'USA'
      OR Country = 'Italy'
      OR Country = 'Germany';

-- Ziel: Vier Länder kompakt mit IN auswählen.
-- Wirkung: IN prüft Gleichheit gegen eine Werteliste.
-- Achtung: Die Werte sind Literale und keine LIKE-Muster.
SELECT *
FROM Customers
WHERE Country IN ('UK', 'USA', 'Italy', 'Germany');

-- Ziel: Einen typischen IN-Fehler nachvollziehen.
-- Wirkung: IN sucht die wörtlichen Werte U%, I% und G%.
-- Achtung: Die Abfrage ist syntaktisch gültig. Für Präfixe braucht es LIKE.
SELECT *
FROM Customers
WHERE Country IN ('U%', 'I%', 'G%');

-- Ziel: Länder mit U, I oder G am Anfang finden.
-- Wirkung: Drei LIKE-Bedingungen werden mit OR kombiniert.
-- Achtung: Das Präfix bezieht sich auf den gespeicherten Ländernamen.
SELECT *
FROM Customers
WHERE Country LIKE 'U%'
      OR Country LIKE 'I%'
      OR Country LIKE 'G%';

-- Ziel: Die Bedeutung eines alleinstehenden Prozentzeichens sehen.
-- Wirkung: LIKE '%' trifft jeden nicht leeren oder leeren Textwert außer NULL.
-- Achtung: Für ein tatsächliches Prozentzeichen ist [%] nötig.
SELECT *
FROM Customers
WHERE CompanyName LIKE '%';

-- Ziel: Ein wörtliches Prozentzeichen im Namen finden.
-- Wirkung: [%] steht für genau das Zeichen %.
-- Achtung: Äußere Prozentzeichen erlauben Text davor und danach.
SELECT *
FROM Customers
WHERE CompanyName LIKE '%[%]%';

-- Ziel: Firmennamen mit Apostroph suchen.
-- Wirkung: Zwei Apostrophe im Literal repräsentieren einen Apostroph.
-- Achtung: In Anwendungscode Filterwerte als Parameter übergeben.
SELECT *
FROM Customers
WHERE CompanyName LIKE '%''%';

-- Ziel: Die ausführliche Präfixsuche erneut zeigen.
-- Wirkung: OR verbindet drei LIKE-Muster.
-- Achtung: Ein gemeinsamer Zeichensatz ist bei Einzelbuchstaben kompakter.
SELECT *
FROM Customers
WHERE Country LIKE 'U%'
      OR Country LIKE 'I%'
      OR Country LIKE 'G%';

-- Ziel: Die Präfixsuche als Zeichenklasse schreiben.
-- Wirkung: [uig] erlaubt an der ersten Stelle einen der drei Buchstaben.
-- Achtung: Die Kollation steuert die Schreibung. ORDER BY 1 hängt von der ersten Ausgabespalte ab.
SELECT *
FROM Customers
WHERE Country LIKE '[uig]%'
ORDER BY 1;

-- Ziel: A an drittletzter Stelle suchen.
-- Wirkung: Die zwei Unterstriche verlangen genau zwei Zeichen nach A.
-- Achtung: Jeder Unterstrich entspricht genau einem Zeichen.
SELECT *
FROM Customers
WHERE CompanyName LIKE '%A__';

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Überschrift zum Beispiel mit einer PIN-Spalte.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- -Tabelle mit Spalte PIN

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Beispieltabelle Kunde fehlt. Numerische Vergleiche lassen führende Nullen außer Acht.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from kunde
-- where PIN >= 1000 and PIN <= 9999

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Beispieltabelle Kunde fehlt. Das Muster prüft vier Ziffern in einem Textwert.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from kunde
-- where PIN not like      '[0-9][0-9][0-9][0-9]'

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Beispieltabelle Kunden mit der Spalte FamName fehlt.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from kunden where
-- famname like 'Meyr'

-- Ziel: Eine phonetische Namenssuche demonstrieren.
-- Wirkung: SOUNDEX bildet aus jedem Namen einen Vergleichscode.
-- Achtung: Phonetische Treffer können falsch positiv sein und hängen von Sprache und Kollation ab.
SELECT SOUNDEX('Meier'),
       SOUNDEX('Maier'),
       SOUNDEX('Mayr');

-- Ziel: Mehrere Zeichenbedingungen in einem Muster kombinieren.
-- Wirkung: Zeichenbereiche und Platzhalter beschreiben Anfang, Mittelteil und Ende.
-- Achtung: Alternativen innerhalb der Klasse brauchen keinen senkrechten Strich. Ein   wäre ein eigenes
-- Zeichen .
SELECT *
FROM Customers
WHERE CompanyName LIKE '[a-ds-u]%[yz]%n_[klmo]';

-- Ziel: Anfang und Restmuster getrennt prüfen.
-- Wirkung: AND verlangt die Erfüllung beider LIKE-Muster.
-- Achtung: Die Teilmuster können sich überlappen. Das Ergebnis muss nicht identisch zum durchgehenden
-- Muster sein.
SELECT *
FROM Customers
WHERE CompanyName LIKE '[a-ds-u]%'
      AND CompanyName LIKE '%[yz]%n_[klmo]';

-- Ziel: Eine integrierte Northwind-Berichtssicht ansehen.
-- Wirkung: Die Projektionsliste liest alle Spalten der quartalsbezogenen Sicht.
-- Achtung: Die Sicht muss in der verwendeten Northwind-Variante vorhanden sein.
SELECT *
FROM [dbo].[Summary of Sales by Quarter];
