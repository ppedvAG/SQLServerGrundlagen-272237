/*
    Common Table Expressions

    Einsatz: Eine CTE benennt ein Zwischenergebnis für genau die anschließende Anweisung.
    Pseudocode: Teilabfrage formulieren → mit WITH benennen → im nächsten SELECT auswerten.
    Tipps: Eine CTE ist keine temporäre Tabelle und wird nicht automatisch materialisiert. Die vorherige
    T-SQL-Anweisung muss mit Semikolon enden.
    Voraussetzung: SQL Server und die Beispieldatenbank Northwind mit dem üblichen dbo-Schema.
*/

-- Ziel: Northwind als Datenbankkontext wählen.
-- Wirkung: USE richtet die folgenden Abfragen auf die Übungsdatenbank.
-- Achtung: Northwind muss auf dem verbundenen Server vorhanden und zugänglich sein.
USE Northwind;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Eine einfache CTE als Abfragequelle verwenden.
-- Wirkung: WITH benennt die Bestellabfrage, die der folgende SELECT liest.
-- Achtung: Der Name CTE gilt nur für diese Anweisung.
WITH CTE AS (
    SELECT *
    FROM Orders
)
SELECT *
FROM CTE;

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Bestellungen klassifizieren und Gruppe A filtern.
-- Wirkung: CASE berechnet TYP in der CTE. Der äußere SELECT kann darauf filtern.
-- Achtung: Die Grenzwerte 100 und 500 gehen in die Klasse B ein.
WITH CTE AS (
    SELECT CustomerID,
           Freight,
           CASE
               WHEN Freight < 100 THEN 'A'
               WHEN Freight > 500 THEN 'C'
               ELSE 'B'
           END AS Typ
    FROM Orders
)
SELECT *
FROM CTE
WHERE Typ = 'A';

-- GO beendet den Batch in SSMS.
GO

-- Ziel: Maximale Fracht je Angestelltem summieren.
-- Wirkung: Die CTE berechnet zuerst MAX je EmployeeID. Die äußere Abfrage summiert diese Gruppenwerte.
-- Achtung: Das ergibt keine Summe aller einzelnen Frachten.
WITH CTE AS (
    SELECT EmployeeID,
           MAX(Freight) AS MaxFracht
    FROM Orders
    GROUP BY EmployeeID
)
SELECT SUM(maxfracht)
FROM CTE;


with cte as 
(Select companyname,o.orderid, sum(unitprice*quantity) as Rsumme  ,
		  row_number() over (partition by c.CompanyName order by SUM(od.UnitPrice * od.Quantity) desc) as Rang
								
 from
			customers c								     			 inner join 
			orders o				on o.CustomerID = c.CustomerID   inner join 
			[Order Details] od		on od.OrderID   = o.OrderID
group by companyname, o.orderid)
select * from cte where rang = 1


common table expression  x