/*
    Gespeicherte Prozeduren

    Einsatz: Prozeduren kapseln wiederverwendbare Abfragen und Änderungen und können Ergebnisse über OUTPUT
    bereitstellen.
    Pseudocode: Parameter definieren → Prozedur in eigenem Batch anlegen → mit EXEC aufrufen → Ergebnis oder
    OUTPUT übernehmen.
    Tipps: Pläne können wiederverwendet oder neu kompiliert werden. Für vVerkauf zuerst Kapitel 09
    ausführen. Löschdemo nur in einer Northwind-Übungsdatenbank ausführen.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine Bestellung vor den Prozedurbeispielen prüfen.
-- Wirkung: OrderID filtert auf einen Bestellkopf.
-- Achtung: Das Ergebnis enthält noch keine Positionsdaten.
SELECT *
FROM Orders
WHERE OrderID = 10248;

-- Ziel: Die Verkaufssicht aus Kapitel 09 als Quelle ansehen.
-- Wirkung: SELECT liest die Sicht mit ihren verbundenen Verkaufsdaten.
-- Achtung: Die Sicht muss vor diesem Kapitel angelegt werden.
SELECT *
FROM vVerkauf;

-- Ziel: Kundeninformationen zur Beispielbestellung ergänzen.
-- Wirkung: CustomerID verknüpft Auftrag und Kunde.
-- Achtung: Bei fehlender Zuordnung liefert INNER JOIN keine Zeile.
SELECT *
FROM Customers AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
WHERE o.OrderID = 10248;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Anweisung kann den Plan-Cache der Instanz leeren und erneute Kompilierungen verursachen.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- dbcc freeproccache

-- Ziel: Diagnosemeldungen für die Sitzung ausschalten.
-- Wirkung: SET STATISTICS deaktiviert IO- und Zeitmeldungen.
-- Achtung: Die Einstellung betrifft die aktuelle Verbindung.
SET STATISTICS IO, TIME OFF;

-- Ziel: Die Sicht mit deaktivierter Statistik erneut ausführen.
-- Wirkung: Die Zeilen erscheinen ohne ergänzende IO- und Zeitstatistiken.
-- Achtung: Für Laufzeitvergleiche können Cache und Serverlast Ergebnisse beeinflussen.
SELECT *
FROM vVerkauf;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine parameterlose Beispielprozedur anlegen.
-- Wirkung: Die gespeicherte SELECT-Anweisung liefert die Serverzeit beim Aufruf.
-- Achtung: CREATE OR ALTER benötigt einen eigenen Batch und passende Rechte.
CREATE OR ALTER PROCEDURE dbo.gpname1
AS
-- Ziel: Die Serverzeit ausgeben.
-- Wirkung: GETDATE liest Datum und Uhrzeit der Serverumgebung.
-- Achtung: Die Ausgabe ist ein DATETIME-Wert.
SELECT GETDATE();

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine Prozedur zur Suche nach Land anlegen.
-- Wirkung: @Land parametrisiert einen Gleichheitsfilter in Customers.
-- Achtung: Datentyp und Länge sollten zur Zielspalte passen.
CREATE OR ALTER PROCEDURE dbo.gp_SucheKunden
    @Land VARCHAR(20)
AS
-- Ziel: Passende Kundensätze ausgeben.
-- Wirkung: WHERE schränkt die Ausgabe anhand der Parameter ein.
-- Achtung: Fehlende oder nicht passende Werte können die Ausgabe leer lassen.
SELECT *
FROM Customers
WHERE Country = @Land;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Kunden aus UK über die Prozedur abrufen.
-- Wirkung: EXEC übergibt UK als ersten Parameter.
-- Achtung: SQL Server kann einen Plan zwischenspeichern. Er ist nicht dauerhaft festgeschrieben.
EXECUTE gp_SucheKunden 'UK';

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Suche um Stadtmuster erweitern.
-- Wirkung: @Stadt nimmt optional ein LIKE-Muster auf und verwendet sonst %.
-- Achtung: Für mögliche NULL-Städte trifft auch % nicht zu.
CREATE OR ALTER PROCEDURE dbo.gp_SucheKunden
    @Land VARCHAR(20),
    @Stadt VARCHAR(50)='%'
AS
-- Ziel: Passende Kundensätze ausgeben.
-- Wirkung: WHERE schränkt die Ausgabe anhand der Parameter ein.
-- Achtung: Fehlende oder nicht passende Werte können die Ausgabe leer lassen.
SELECT *
FROM Customers
WHERE Country = @Land
      AND City LIKE @Stadt;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: US-Kunden aus Seattle abrufen.
-- Wirkung: Die zwei Werte werden in Parameterreihenfolge übergeben.
-- Achtung: Benannte Parameter erleichtern das Lesen und Umordnen.
EXECUTE gp_SucheKunden 'USA', 'Seattle';

-- Ziel: Kundenkennungen für den Präfixtest ansehen.
-- Wirkung: Die Tabelle dient als Ausgangspunkt für die folgenden Aufrufe.
-- Achtung: CustomerID ist in Northwind eine kurze Zeichenkennung.
SELECT *
FROM Customers;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Diese Beispielaufrufe stehen vor der Definition. Die lauffähigen Aufrufe folgen danach.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- exec gpSucheKdid 'ALFKI' --1
-- exec gpSucheKdid 'A' --4
-- exec gpSucheKdid --alle

-- Ziel: Arithmetische Addition demonstrieren.
-- Wirkung: Zwei numerische Literale liefern 3.
-- Achtung: Die Operanden bestimmen den Ergebnistyp.
SELECT 1 + 2;

-- Ziel: Zeichenketten verketten.
-- Wirkung: Bei zwei Zeichenketten fügt + die Werte zusammen.
-- Achtung: Für gemischte Typen kann eine explizite Umwandlung erforderlich sein.
SELECT 'A' + 'B';

-- Ziel: Eine Ziffer als Text verketten.
-- Wirkung: Die Anführungszeichen machen 1 zum Textliteral.
-- Achtung: Eine unquotierte Zahl könnte eine implizite numerische Konvertierung erzwingen.
SELECT '1' + 'A';

-- Ziel: NULL in einem numerischen Ausdruck untersuchen.
-- Wirkung: Eine Addition mit fehlendem Wert ergibt NULL.
-- Achtung: Nutze COALESCE nur, wenn ein Ersatzwert fachlich richtig ist.
SELECT NULL + 2;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Suche nach Kundenpräfix kapseln.
-- Wirkung: Der Parameter wird mit % zu einem LIKE-Muster ergänzt.
-- Achtung: Enthält der Parameter Platzhalterzeichen, werden diese als Muster ausgewertet.
CREATE OR ALTER PROCEDURE dbo.gpSucheKdid
    @CustID VARCHAR(5)='%'
AS
-- Ziel: Passende Kundensätze ausgeben.
-- Wirkung: WHERE schränkt die Ausgabe anhand der Parameter ein.
-- Achtung: Fehlende oder nicht passende Werte können die Ausgabe leer lassen.
SELECT *
FROM Customers
WHERE CustomerID LIKE @CustID + '%';

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine vollständige Kundenkennung suchen.
-- Wirkung: Der Parameter erzeugt ein Präfixmuster mit der gesamten Kennung.
-- Achtung: Für ALFKI ist höchstens eine Zeile zu erwarten.
EXECUTE dbo.gpSucheKdid 'ALFKI';

-- Ziel: Alle Kundenkennungen mit A als Präfix suchen.
-- Wirkung: Die Prozedur ergänzt A um einen Platzhalter für die restlichen Zeichen.
-- Achtung: Die Trefferzahl hängt vom Datenstand ab.
EXECUTE dbo.gpSucheKdid 'A';

-- Ziel: Den Standardparameter der Präfixsuche testen.
-- Wirkung: Ohne Argument verwendet die Prozedur ein allgemeines LIKE-Muster.
-- Achtung: Ein LIKE-Muster passt nicht auf NULL.
EXECUTE dbo.gpSucheKdid;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Merktext zu INSERT, UPDATE und DELETE in Prozeduren.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- PROC kann auch INS UP DEL

-- Ziel: Die temporäre Übungstabelle für einen erneuten Lauf vorbereiten.
-- Wirkung: DROP TABLE IF EXISTS entfernt eine ältere Kopie aus derselben Sitzung.
-- Achtung: Die folgende SELECT-INTO-Anweisung baut die Kopie neu auf.
DROP TABLE IF EXISTS #CustomersEU;

-- Ziel: Kundendaten für Änderungsbeispiele kopieren.
-- Wirkung: Eine lokale temporäre Tabelle isoliert die Übung von der Originaltabelle.
-- Achtung: Die Kopie enthält nur die vier ausgewählten Länder.
SELECT CustomerID,
       CompanyName,
       City,
       Country
INTO #CustomersEU
FROM Customers
WHERE Country IN ('Italy', 'Austria', 'Germany', 'France');

-- Ziel: Einen Kunden per Schlüssel aus der Übungskopie löschen.
-- Wirkung: DELETE sucht die passende CustomerID.
-- Achtung: Der Kunde kann in der Länderauswahl fehlen. Dann werden null Zeilen gelöscht.
DELETE #CustomersEU
WHERE CustomerID = 'ALFKI';

-- Ziel: Kunden der Kopie mit einer günstigen Bestellung löschen.
-- Wirkung: Der JOIN findet jede passende Kundenzeile in #CustomersEU.
-- Achtung: Eine passende Bestellung genügt für das Löschen des Kunden aus der Kopie.
DELETE c
FROM #CustomersEU AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
WHERE o.Freight < 20;

-- Ziel: Die verbliebenen Kundendaten ansehen.
-- Wirkung: SELECT zeigt den Zwischenstand nach den Löschbeispielen.
-- Achtung: Eine neue Sitzung muss die Kopie erneut anlegen.
SELECT *
FROM #CustomersEU;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Der Tabellenname ist falsch geschrieben. Das Beispiel bleibt als Fehlerdemo erhalten.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- update custmersEU set city = 'Vendig' where city = 'ROM'

-- Ziel: Kundenzeilen mit der Stadt Rom kontrollieren.
-- Wirkung: Der Filter prüft den Stadtwert in der Kopie.
-- Achtung: Die Kollation entscheidet, ob ROM und Rom gleichwertig sind.
SELECT *
FROM #CustomersEU
WHERE City = 'ROM';

-- Ziel: Den JOIN der Löschübung nach der Änderung kontrollieren.
-- Wirkung: Die Abfrage sucht weiterhin passende Bestellungen zu den verbliebenen Kunden.
-- Achtung: Nach dem vorherigen DELETE sollte die betreffende Treffermenge leer sein.
SELECT *
FROM #CustomersEU AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
WHERE o.Freight < 20;

-- Ziel: Ein Länderfeld der Übungskopie ändern.
-- Wirkung: Die Verknüpfung findet Kunden mit einer Bestellung von Angestelltem 8 und setzt Country auf X.
-- Achtung: Der Alias c bezeichnet die Zieltabelle. Das Original bleibt außerhalb des UPDATE-Ziels.
UPDATE c
SET Country = 'X'
FROM #CustomersEU AS c
     INNER JOIN Orders AS o
         ON c.CustomerID = o.CustomerID
WHERE EmployeeID = 8;

-- Ziel: Die zu BLAUS gehörenden Bestellpositionen vor einer Löschung prüfen.
-- Wirkung: Der JOIN verfolgt die Beziehung von Bestellkopf zu Position.
-- Achtung: Bestellpositionen liegen in der Abhängigkeitshierarchie vor den Bestellungen.
SELECT *
FROM [Order Details] AS od
     INNER JOIN Orders AS o
         ON o.OrderID = od.OrderID
WHERE o.CustomerID = 'BLAUS';

-- Ziel: Zu löschende Bestellköpfe prüfen.
-- Wirkung: Die CustomerID filtert die Bestellungen des Zielkunden.
-- Achtung: Fremdschlüssel können das Löschen blockieren, solange Positionen existieren.
SELECT *
FROM Orders
WHERE CustomerID = 'BLAUS';

-- Ziel: Den Kundenstammsatz vor einer Löschung prüfen.
-- Wirkung: Der Schlüssel identifiziert die betroffene Kundenzeile.
-- Achtung: Wenn der Kunde schon fehlt, zeigt die Abfrage ein leeres Resultset.
SELECT *
FROM Customers
WHERE CustomerID = 'BLAUS';

-- Ziel: Bestellpositionen per Unterabfrage prüfen.
-- Wirkung: IN übernimmt die Bestellnummern des ausgewählten Kunden.
-- Achtung: Für die Löschreihenfolge sind weiterhin die Fremdschlüssel maßgeblich.
SELECT *
FROM [Order Details]
WHERE OrderID IN (SELECT OrderID
                  FROM Orders
                  WHERE CustomerID = 'BLAUS');

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine reine Vorschauprozedur für die Kundenlöschung bauen.
-- Wirkung: Drei SELECTs zeigen Positionen, Bestellungen und Kundenzeile.
-- Achtung: Die späteren Varianten ersetzen diese Definition.
CREATE OR ALTER PROCEDURE dbo.gp_delKunden
    @CustID VARCHAR(5)
AS
-- Ziel: Betroffene Bestellpositionen in der Vorschau zeigen.
-- Wirkung: Die Bestellung vermittelt die CustomerID zu den Positionen.
-- Achtung: Eine Bestellung kann mehrere passende Positionen liefern.
SELECT *
FROM [Order Details] AS od
     INNER JOIN Orders AS o
         ON o.OrderID = od.OrderID
WHERE o.CustomerID = @CustID;
-- Ziel: Betroffene Bestellungen in der Vorschau zeigen.
-- Wirkung: WHERE begrenzt die Ausgabe auf die übergebene Kundenkennung.
-- Achtung: Ein Kunde kann mehrere oder keine Bestellungen haben.
SELECT *
FROM Orders
WHERE CustomerID = @CustID;
-- Ziel: Passende Kundensätze ausgeben.
-- Wirkung: WHERE schränkt die Ausgabe anhand der Parameter ein.
-- Achtung: Fehlende oder nicht passende Werte können die Ausgabe leer lassen.
SELECT *
FROM Customers
WHERE CustomerID = @CustID;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die Vorschau für BLAUS abrufen.
-- Wirkung: Der Aufruf liefert drei Resultsets.
-- Achtung: Dieser Test gehört direkt hinter die Vorschauversion.
EXECUTE gp_delKunden 'BLAUS';

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Die minimale Löschprozedur demonstrieren.
-- Wirkung: Sie entfernt Positionen, Bestellungen und schließlich den Kunden.
-- Achtung: Eine echte Löschung über mehrere Tabellen braucht eine Transaktion und Fehlerbehandlung.
CREATE OR ALTER PROCEDURE dbo.gp_delKunden
    @CustID VARCHAR(5)
AS
-- Ziel: Die Positionen des Zielkunden entfernen.
-- Wirkung: JOIN filtert die Positionen über die Bestellungen des Kunden.
-- Achtung: Positionen zuerst entfernen, da sie auf Bestellköpfe verweisen.
DELETE od
FROM [Order Details] AS od
     INNER JOIN Orders AS o
         ON o.OrderID = od.OrderID
WHERE o.CustomerID = @CustID;
-- Ziel: Die Bestellköpfe des Zielkunden entfernen.
-- Wirkung: CustomerID begrenzt DELETE auf dessen Bestellungen.
-- Achtung: Die Positionen müssen bereits gelöscht sein.
DELETE Orders
WHERE CustomerID = @CustID;
-- Ziel: Den Kundenstammsatz entfernen.
-- Wirkung: CustomerID bestimmt die zu löschende Zeile.
-- Achtung: Erst ausführen, wenn die Bestellungen entfernt sind.
DELETE Customers
WHERE CustomerID = @CustID;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Diese Ausführung würde einen Kunden samt Bestellungen ohne Rücknahme löschen.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- exec gp_delKunden 'Blaus'

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Vorschau und Löschmodus in einer Prozedur verbinden.
-- Wirkung: Der Standardwert 1 wählt die SELECT-Vorschau. Der andere Zweig führt die Löschung aus.
-- Achtung: Der Löschzweig wird unten nur mit expliziter Transaktion getestet.
CREATE OR ALTER PROCEDURE dbo.gp_delKunden
    @CustID VARCHAR(5),
    @test INT=1
AS
-- Ziel: Vorschau oder Löschung auswählen.
-- Wirkung: Der Parameter @test steuert den ausgeführten Block.
-- Achtung: Der Standardwert führt zur Vorschau.
IF @test = 1
    BEGIN
        -- Ziel: Betroffene Bestellpositionen in der Vorschau zeigen.
        -- Wirkung: Die Bestellung vermittelt die CustomerID zu den Positionen.
        -- Achtung: Eine Bestellung kann mehrere passende Positionen liefern.
        SELECT *
        FROM [Order Details] AS od
             INNER JOIN Orders AS o
                 ON o.OrderID = od.OrderID
        WHERE o.CustomerID = @CustID;
        -- Ziel: Betroffene Bestellungen in der Vorschau zeigen.
        -- Wirkung: WHERE begrenzt die Ausgabe auf die übergebene Kundenkennung.
        -- Achtung: Ein Kunde kann mehrere oder keine Bestellungen haben.
        SELECT *
        FROM Orders
        WHERE CustomerID = @CustID;
        -- Ziel: Passende Kundensätze ausgeben.
        -- Wirkung: WHERE schränkt die Ausgabe anhand der Parameter ein.
        -- Achtung: Fehlende oder nicht passende Werte können die Ausgabe leer lassen.
        SELECT *
        FROM Customers
        WHERE CustomerID = @CustID;
    END
ELSE
    BEGIN
        -- Ziel: Die Positionen des Zielkunden entfernen.
        -- Wirkung: JOIN filtert die Positionen über die Bestellungen des Kunden.
        -- Achtung: Positionen zuerst entfernen, da sie auf Bestellköpfe verweisen.
        DELETE od
        FROM [Order Details] AS od
             INNER JOIN Orders AS o
                 ON o.OrderID = od.OrderID
        WHERE o.CustomerID = @CustID;
        -- Ziel: Die Bestellköpfe des Zielkunden entfernen.
        -- Wirkung: CustomerID begrenzt DELETE auf dessen Bestellungen.
        -- Achtung: Die Positionen müssen bereits gelöscht sein.
        DELETE Orders
        WHERE CustomerID = @CustID;
        -- Ziel: Den Kundenstammsatz entfernen.
        -- Wirkung: CustomerID bestimmt die zu löschende Zeile.
        -- Achtung: Erst ausführen, wenn die Bestellungen entfernt sind.
        DELETE Customers
        WHERE CustomerID = @CustID;
    END;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Außerhalb der Prozedur steht @CustID nicht zur Verfügung.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- delete [Order Details] from  [Order Details] od inner join orders o on o.OrderID=od.orderid
-- where o.customerid = @CustID
-- delete  from orders  where customerid =  @CustID
-- delete  from customers     where customerid = @CustID

-- Ziel: Den Löschtest in eine Transaktion einschließen.
-- Wirkung: BEGIN TRANSACTION hält Änderungen bis zum Abschluss offen.
-- Achtung: Verwende für die Übung eine Sitzung ohne bereits laufende Transaktion.
BEGIN TRANSACTION;

-- Ziel: Die Löschreihenfolge für ANATR testen.
-- Wirkung: Der Wert 0 aktiviert den Löschzweig.
-- Achtung: Die nachfolgende Rücknahme gehört zum selben Test und zur selben Sitzung.
EXECUTE gp_delKunden 'ANATR', 0;

-- Ziel: Die Änderungen des Löschtests zurücknehmen.
-- Wirkung: ROLLBACK verwirft die offenen Änderungen.
-- Achtung: SQL Server rollt dabei auch eventuell umgebende Transaktionen zurück.
ROLLBACK;

-- Ziel: Eine weitere Transaktion zur Beobachtung öffnen.
-- Wirkung: Die folgenden Anweisungen laufen in einer gemeinsamen Transaktion.
-- Achtung: Lange offene Transaktionen können andere Sitzungen blockieren.
BEGIN TRANSACTION;

-- Ziel: Die Anzahl offener Transaktionsebenen anzeigen.
-- Wirkung: @@TRANCOUNT zeigt den Zähler der aktuellen Sitzung.
-- Achtung: Ein positiver Zähler allein zeigt nicht, ob die Transaktion noch bestätigt werden kann.
SELECT @@TRANCOUNT;

-- Ziel: Den Zielkunden FISSA prüfen.
-- Wirkung: SELECT zeigt den Stammsatz vor dem DELETE.
-- Achtung: Der Beispielkunde kann bereits fehlen.
SELECT *
FROM Customers
WHERE CustomerID = 'FISSA';

-- Ziel: Einen Kunden ohne Bestellungen testweise löschen.
-- Wirkung: NOT EXISTS schützt vor vorhandenen Orders und WHERE beschränkt das Ziel auf FISSA.
-- Achtung: Die folgende Rücknahme ist Teil des Beispiels.
DELETE Customers
WHERE CustomerID = 'FISSA'
      AND NOT EXISTS (SELECT 1
                      FROM Orders
                      WHERE CustomerID = 'FISSA');

-- Ziel: Die zweite Demo zurückrollen.
-- Wirkung: ROLLBACK verwirft die Änderung und beendet die Transaktion.
-- Achtung: Danach wäre ein separates COMMIT ohne neue Transaktion ungültig.
ROLLBACK;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Nach ROLLBACK ist hier keine Transaktion zum Bestätigen offen.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- commit

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine Prozedur mit einem Ergebnisraster anlegen.
-- Wirkung: AVG berechnet die Durchschnittsfracht für ein Versandland.
-- Achtung: Ohne passende Frachtwerte ergibt AVG NULL.
CREATE OR ALTER PROCEDURE dbo.gpdemo1
    @ShipCountry VARCHAR(20)
AS
-- Ziel: Den Frachtdurchschnitt anzeigen.
-- Wirkung: AVG berechnet den Durchschnitt für das übergebene Versandland.
-- Achtung: Frachtwerte mit NULL werden übersprungen.
SELECT AVG(Freight)
FROM Orders
WHERE ShipCountry = @ShipCountry;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Den Durchschnitt für die USA abrufen.
-- Wirkung: EXEC gibt den Wert als einzeiliges Resultset aus.
-- Achtung: Diese Version übergibt den Wert nicht an eine Variable.
EXECUTE gpdemo1 'USA';

-- Ziel: Eine Variable für einen Geldwert demonstrieren.
-- Wirkung: DECLARE legt @varFracht im aktuellen Batch an.
-- Achtung: Die spätere OUTPUT-Demo deklariert ihre Variable im Aufrufbatch neu.
DECLARE @varFracht AS MONEY;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Einen Durchschnitt als Ausgabeparameter verfügbar machen.
-- Wirkung: Die Prozedur liefert ein Raster und schreibt den Wert zusätzlich nach @parFracht.
-- Achtung: Der Aufrufer muss OUTPUT verwenden, wenn seine Variable aktualisiert werden soll.
CREATE OR ALTER PROCEDURE dbo.gpdemo1
    @ShipCountry VARCHAR(20),
    @ParFracht MONEY OUTPUT
AS
-- Ziel: Den Frachtdurchschnitt anzeigen.
-- Wirkung: AVG berechnet den Durchschnitt für das übergebene Versandland.
-- Achtung: Frachtwerte mit NULL werden übersprungen.
SELECT AVG(Freight)
FROM Orders
WHERE ShipCountry = @ShipCountry;
-- Ziel: Den Ausgabeparameter füllen.
-- Wirkung: SELECT weist @parFracht den Durchschnitt für das Versandland zu.
-- Achtung: AVG liefert NULL, wenn keine passenden Frachtwerte vorliegen.
SELECT @ParFracht = AVG(Freight)
FROM Orders
WHERE ShipCountry = @ShipCountry;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Der Aufruf enthält unkommentierten Erklärungstext. Der neue Ausgabeparameter ist erforderlich.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- exec gpdemo1 'USA', @parfracht ist aktuell auch Pflicht

-- Ziel: Benannte Parameter in anderer Reihenfolge übergeben.
-- Wirkung: EXEC weist die Werte über Parameternamen zu.
-- Achtung: Ohne OUTPUT am Aufruf wird der Rückgabewert nicht in einer Variablen gespeichert.
EXECUTE gpdemo1 @ParFracht = 12, @ShipCountry = 'USA';

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Die Variable @var wurde im aufrufenden Batch nicht deklariert.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- exec gpdemo1 'USA', @parfracht = @var output

-- Ziel: Eine Variable für den erhaltenen Durchschnitt reservieren.
-- Wirkung: DECLARE legt den passenden MONEY-Typ an.
-- Achtung: Die Variable muss im Batch des Aufrufs liegen.
DECLARE @ergebnis AS MONEY;

-- Ziel: Den Prozedurwert in einer Variablen übernehmen.
-- Wirkung: OUTPUT kopiert den berechneten Wert nach @ergebnis.
-- Achtung: Der Datentyp der Variablen muss kompatibel sein.
EXECUTE gpdemo1 'USA', @ParFracht = @ergebnis OUTPUT;

-- Ziel: Den erfassten Wert kontrollieren.
-- Wirkung: SELECT gibt die lokale Ergebnisvariable aus.
-- Achtung: Ein NULL-Wert kann eine leere Treffermenge repräsentieren.
SELECT @ergebnis;

-- Ziel: Das ursprüngliche Beispiel oder die Syntaxskizze nachvollziehen.
-- Wirkung: Ein Resultset aus EXEC lässt sich nicht durch diesen Platzhalter wie ein skalarer Ausdruck
-- benutzen.
-- Achtung: Der Abschnitt dient als kommentierte Referenz.
-- select * from orders where freight <  (Ergebnis aus Proc)
