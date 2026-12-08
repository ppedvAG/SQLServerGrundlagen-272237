-- ============================================================
-- Modul M-007 | INNER, OUTER, CROSS und SELF JOIN
-- Trainer-Demos | Microsoft SQL Server / T-SQL
-- Voraussetzung: Beispieldatenbank Northwind (dbo-Schema)
-- Ausführung: SQL Server Management Studio (SSMS)
-- Hinweis: Abschnitte einzeln markieren und ausführen.
-- ============================================================
--
-- Lernziele dieses Moduls:
--   * Tabellen über Primär- und Fremdschlüssel verbinden
--   * INNER JOIN und LEFT JOIN fachlich unterscheiden
--   * Hierarchien mit einem SELF JOIN darstellen
--
-- Trainerhinweis: Jeden Abschnitt einzeln markieren, zunächst
-- das erwartete Ergebnis besprechen und erst danach ausführen.
-- ============================================================
USE Northwind;
GO

-- ------------------------------------------------------------
-- Demo 1: INNER JOIN
-- Ziel und Ablauf:
-- Orders.CustomerID verweist auf Customers.CustomerID.
-- Erwartetes Ergebnis:
-- Ein INNER JOIN liefert nur Bestellungen mit passendem Kunden.
-- Typischer Stolperstein:
-- Fehlt die ON-Bedingung, entsteht ein kartesisches Produkt.
-- Lernpunkt: Nur übereinstimmende Schlüssel werden verbunden.
SELECT TOP (10)
    o.OrderID,
    c.CompanyName
FROM dbo.Orders AS o
INNER JOIN dbo.Customers AS c
    ON c.CustomerID = o.CustomerID
ORDER BY o.OrderID;
GO

-- ------------------------------------------------------------
-- Demo 2: LEFT JOIN
-- Ziel und Ablauf:
-- Der LEFT JOIN behält jeden Kunden; fehlende Bestellungen erscheinen als NULL.
-- Erwartetes Ergebnis:
-- COUNT(o.OrderID) zählt nur vorhandene Bestellungen und ergibt bei fehlenden Treffern 0.
-- Typischer Stolperstein:
-- COUNT(*) würde beim LEFT JOIN auch die erhaltene Kundenzeile zählen.
-- Lernpunkt: LEFT JOIN behält auch Kunden ohne Bestellung.
SELECT
    c.CustomerID,
    COUNT(o.OrderID) AS Bestellungen
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o
    ON o.CustomerID = c.CustomerID
GROUP BY c.CustomerID;
GO

-- ------------------------------------------------------------
-- Demo 3: SELF JOIN
-- Ziel und Ablauf:
-- Die Employees-Tabelle erhält zwei Aliase: e für Mitarbeiter und v für Vorgesetzte.
-- Erwartetes Ergebnis:
-- Auch Mitarbeiter ohne Vorgesetzten bleiben durch LEFT JOIN sichtbar.
-- Typischer Stolperstein:
-- SELF JOIN ist kein eigener JOIN-Typ, sondern dieselbe Tabelle mit verschiedenen Rollen.
-- Lernpunkt: Eine Tabelle wird mit sich selbst verbunden.
SELECT
    e.LastName AS Mitarbeiter,
    v.LastName AS Vorgesetzter
FROM dbo.Employees AS e
LEFT JOIN dbo.Employees AS v
    ON e.ReportsTo = v.EmployeeID;
GO
SELECT 
	Spalten, Spalten as ALIAS
	..
FROM TABELLE
WHERE
		SPALTE > < between, in 
		, like --Wildcards: _ , % , []
		AND | OR 
		SPALTE 
ORDER BY SPALTE, ALIAS, Ordnungszahl asc | desc

/*
Um Spalten nebeneinander aus verschiedenen Tabellen anzuzeigen, muss ein JOIN verwendet werden.

Es gibt allerdings mehrere Arten von JOINs, die sich in der Art der Verknüpfung unterscheiden.

Der INNER JOIN liefert nur die Datensätze, die in beiden Tabellen vorkommen.

Der LEFT JOIN liefert alle Datensätze der linken Tabelle 
		und die passenden Datensätze der rechten Tabelle.

Der Right JOIN liefert alle Datensätze der rechten Tabelle 
		und die passenden Datensätze der linken Tabelle.

Der CROSS JOIN liefert alle Kombinationen der Datensätze beider Tabellen.

Der FULL OUTER JOIN liefert alle Datensätze beider Tabellen, auch wenn keine Übereinstimmung besteht.

Der sogenannte SELF JOIN ist ein Join, bei dem eine Tabelle mit sich selbst verknüpft wird.

*/

--JOIN:

--INNER JOIN
--LEFT | RIGHT JOIN
--CROSS JOIN

--INNER JOIN



SELECT * 
FROM TABELLE T1 JOIN (LEFT/RIGHT/INNER) TABELLE T2
	ON T1.SP = T2.SP


select 
	c.customerid, c.companyname,
	o.*
from 
	customers c inner join orders o 
	on c.customerid = o.customerid
order by c.customerid



--Zeige den Angestelltennamen, 
--die Bestellnummer und die Frachtkosten 
--und das Bestelldatum an

--es müssen 830 Zeilen rauskommen


select 
	  e.LastName , e.FirstName
	, o.OrderDate, o.freight, o.orderid
FROM 
	Orders o inner join Employees e		
			ON 
				o.EmployeeID = e.EmployeeID


 select * from [Order Details]

 --Liste mit Bestellnummer, Menge, Preis, Produktname und 	 PosSumme
 -- Qunatity * Unitprice as PosSumme
-- wir brauchen zusätzlich die Tabelle Products 

  select 
		od.OrderID, od.UnitPrice, od.Quantity
	,	p.ProductName
	,	(od.UnitPrice* od.Quantity) as Possumme  
  from 
		[Order Details]  OD inner join Products P
			ON 
					P.ProductID = OD.ProductID


   --JOIN über mehr Tabellen


   SELECT	
   *
   FROM TABELLE T1 JOIN TABELLE T2 ON t1.sp = t2.sp
				   JOIN TABELLE T3 ON t2.sp = t3.sp
				   JOIN TABELLE t4 on t3.sp = t4.sp



   --welche Firma hat welches Produkt gekauft?

   	--Customers --> Orders -- Order Details --> Products
	--        customerid	orderid		productid

	SELECT 
			c.CompanyName, p.ProductName
	FROM
			Customers c inner join orders o on c.customerid = o.customerid
						inner join [Order Details] od on od.OrderID=o.orderid
						inner join products p on p.ProductID= od.ProductID
	order by c.CompanyName, p.ProductName



	---Ergänze diese Abfrage um den Namen des Angestellen,
	-- der das Produkt verkauft

SELECT 
		c.CompanyName, p.ProductName, e.lastname
FROM
		Customers c		inner join orders o			  on c.customerid = o.customerid
						inner join [Order Details] od on od.OrderID   = o.orderid
						inner join products p		  on p.ProductID  = od.ProductID
						inner join Employees e		  on e.EmployeeID = o.EmployeeID
order by 
		  c.CompanyName
		, p.ProductName		


 --Gibt es Kunden die nichts kauften

 --LEFT und RIGHT JOIN
--Falls es keine Übereinstiummung gbt, muss SQL Server dennoch etwas ausgeben:: NULL
--wie suche ich nach NULL 
--da jeder math Vergleich immer zu NULL führt   sp = NULL.. führt zu keinem Ergebnis
-- where sp is null

 select * 
from 
			Tabelle t1 left join Tabelle t2 on t1.sp = t2.sp


select * 
from 
			Tabelle t2 right join Tabelle t1 on t1.sp = t2.sp


 --Left join:  die Tabelle , die links vom Join steht
 --Right join: die Tabelle , die rechts vom Join steht

select * 
from 
		customers c left join orders o on c.customerid = o.customerid
 where o.orderid is null


 select 
		c.*, o.*
 from 
		orders o right join customers c on c.customerid = o.customerid
 where 
		o.orderid is null


--Gibt es Bestellungen mit Kunden, die nicht existieren

select 
		o.customerid, c.CustomerID
from 
		orders o left join customers c on c.CustomerID=o.CustomerID
where 
		c.CustomerID is null
		--muss leer Menge sein


 --was macht dieser Join
select * from customers cross join orders

select 92*830	  --76360


	  select * from customers
	  select * from employees


	  --Gib die Kunde aus und den Angestellten, der in der seleben Stadt wohnt , wie der Kunde


select 
		  c.CompanyName, c.city
		, e.lastname,    e.city
 from
		customers c inner join employees e on c.city = e.city


 --Eine Liste mit all den Städten, in denen kein Angstellter ist

 select 
		  c.CompanyName, c.city
		, e.lastname,    e.city
 from
		customers c left join employees e on c.city = e.city
where e.city is null


 --ich brauche alle Angestellten und deren Stellvertreter
 --Stellvertretung = man muss in der gleichen  Stadt sein
select 
	e1.lastname, e1.city, e2.lastname, e2.city 
from 
	employees  e1 inner join employees e2 ON e1.city = e2.city
--man muss noch filtern, dass ein Angestellter sich nicht selbst vertreten kann
where
		e1.lastname <> e2.lastname
order by e1.city



















