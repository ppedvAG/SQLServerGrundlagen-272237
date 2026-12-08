-- ============================================================
-- Modul M-003 | SELECT, DISTINCT, TOP und Aliase
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Ausgabespalten gezielt auswählen und benennen
--   * Dubletten mit DISTINCT entfernen
--   * TOP immer mit einer fachlich passenden Sortierung kombinieren
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: Spalten und Alias
-- Ziel und Ablauf:
-- Aliase ändern nur die Spaltenüberschrift des Ergebnisses, nicht den Namen in der Tabelle.
-- Erwartetes Ergebnis:
-- Das Ergebnis zeigt Produkt und Preis mit lesbaren deutschen Überschriften.
-- Typischer Stolperstein:
-- Ein Alias darf in derselben SELECT-Liste nicht für einen weiteren Ausdruck verwendet werden.
-- Lernpunkt: Aliase verbessern die Lesbarkeit.
SELECT
    ProductName AS Produkt,
    UnitPrice AS Preis
FROM dbo.Products;
GO

-- ------------------------------------------------------------
-- Demo 2: Eindeutige Werte
-- Ziel und Ablauf:
-- DISTINCT betrachtet die Kombination aller ausgewählten Spalten.
-- Erwartetes Ergebnis:
-- Jedes vorhandene Land erscheint höchstens einmal und wird alphabetisch sortiert.
-- Typischer Stolperstein:
-- Zusätzliche Spalten können scheinbare Dubletten wieder sichtbar machen.
-- Lernpunkt: DISTINCT entfernt Dubletten.
SELECT DISTINCT Country
FROM dbo.Customers
ORDER BY Country;
GO

-- ------------------------------------------------------------
-- Demo 3: TOP mit Sortierung
-- Ziel und Ablauf:
-- SQL Server sortiert zuerst absteigend nach Preis und bei Preisgleichheit nach Produktname.
-- Erwartetes Ergebnis:
-- Es erscheinen die fünf teuersten Produkte.
-- Typischer Stolperstein:
-- TOP ohne ORDER BY ist nicht deterministisch.
-- Lernpunkt: Mit ORDER BY wird TOP nachvollziehbar.
SELECT TOP (5)
    ProductName,
    UnitPrice
FROM dbo.Products
ORDER BY UnitPrice DESC, ProductName;
GO


/*
Ergebnisse von Abfragen können noch weiter beeinflusst werden.
Mit TOP und DISTINCT filtern zb Doppelte Datensätze aus dem Ergebnis heraus (DISTINCT)
oder geben nur die ersten (TOP) Treffer aus.

Der TOP kann noch weiter bestimmt werden durch die Anzahl n (TOP N) 
oder durch eine Prozentangabe (TOP N PERCENT).
Allerdings wäre das ERgebnis des TOP Befehls nicht vorhersehbar ohne ein ORDER BY, da die Reihenfolge
der Datensätze nicht garantiert ist.

Manchmal kann es vorkommen, dass der letzte Wert, nachdem sortiert wurde einen weiteren übereinstimmende Wert danach besitzt. Um diesen "Überhang" darzustellen kann man die Klause WITH TIES verwenden (Biuldlich eine Krawatte). Dann werden alle Datensätze ausgegeben, die den gleichen Wert wie der letzte Datensatz haben.


*/


--Distinct filter doppelte DAtensätze der Ergebnis
--TIPP:
-- erzwinge nie einen Distinct, wenn es keine doppelten Zeilen geben kann. 
-- zB. ID Werte


select distinct city, customerid from customers


--DEMO
--Höchster und kleinster Frachtkostenwert


select top 1
	freight 
from orders 
order by freight asc   --0.02



select top 1
	freight 
from orders 
order by freight desc  --1007,64


select top 13 * from orders order by freight

select top 10 percent * from orders order by freight



--Firma = Wilde 13
--13 jähriges Jubläum
--13 Kreuzfahrten
--top 13 Kunden

---die top 13 Kunden gemessen an Frachkosten   aufsteigend
--Kunden und Frachtkosten

select top 13 with ties customerid, freight  from orders order by freight


select city from customers
UNION ALL  --filter keine doppelten Zeilen
select city from employees


select 100
UNION
select 200
UNION 
select 300
UNION	   --filter doppelte Ergebniszeilen
select 100



select customerid, companyname, city, country
INTO CustomersEU
from customers
where
	country in ('Italy', 'Ausstria', 'Germany', 'France')	  --25



 --UNION : alle Tabelle müssen selbe Spaltenzahl ausgeben
 --und Datentypen müssen kopatibel sein
select customerid, companyname, city, country from customers
UNION
select customerid, companyname, city, country from customersEU

select customerid, companyname,  country from customers
UNION  ALL
select customerid, companyname, country from customersEU


--gibt es zwischen diesen beiden Tabelle identisch Datensätze

select customerid, companyname, city, country from customers
INTERSECT
select customerid, companyname, city, country from customersEU


select  city from customers
INTERSECT
select  city from customersEU



--welche Datensätze komme in CustomerEU vor, aber nicht in Customers

select  customerid, companyname, city, country from customersEU
except
select  customerid, companyname, city, country from 	  Customers



select  customerid, companyname, city, country from Customers
except
select  customerid, companyname, city, country from 	  customersEU


















