
/*
SELECT  TOP n |  n Percent    DISTINCT
		Spalten,
		Text, Zahlen
		Mathe as Alias
		F(), Agg(),
		(SELECT...) muss 1 Wert sein

FROM 
	TAB1 A inner|left|right|cross|full join Tab2 B on A.sp1 = B.sp1
	      inner|left|right|cross|full join  (select ...) t
		  inner|left|right|cross|full join  t.sp3 = B.sp3 AND OR 
WHERE
		SP >< <> >= <=  
		like '%', '_'  
		SP = (Select ..) darf nur einen Wert zurückgeben
		SP  IN  (Select ..)  Tabelle mit nur 1 Spalten
GROUP BY
		Spalten des SELECT , aber keine AGG und kein Alias
HAVING AGG > ... sollte nie eine Spalte sein.
Order by  sp desc asc

--View
CREATE OR ALTER VIEW  NAME
as
..Code darf nur 1 Select .. jede Spalte muss einen Namen besitzten






ORDER BY  (ein muss bei Views)





-- 
--  Wir suchen alle US-Firmen und deren Rechnungssummen,
-->bei denen deren Frachtkosten über den Durchschnittsfrachtkosten liegen


select companyname , RSUMME from 
(
select 
		c.CompanyName
		, o.OrderID
		, sum (od.UnitPrice*od.Quantity)  as RSUMME
from
			customers c								     			 inner join 
			orders o				on o.CustomerID = c.CustomerID   inner join 
			[Order Details] od		on od.OrderID   = o.OrderID
where		c.Country = 'USA'
			AND 
			freight > (select avg(freight) from orders) --78,2442

group by 
		c.CompanyName
		, o.OrderID
		) t
order by 1 ,2,3



select avg(max(rsumme))

select CompanyName, rsumme from #t

--1. Zeigen alle Rechnungsummen pro Kunde
--2. Nimm pro Kunde nur den höchsten Wert
--3  Und jetzt den Durchschnitt bilden

-- Wie  höchsten Rechnungssummen pro Angestellten

Select companyname,o.orderid, sum(unitprice*quantity) as Rsumme  
into #t1 from
			customers c								     			 inner join 
			orders o				on o.CustomerID = c.CustomerID   inner join 
			[Order Details] od		on od.OrderID   = o.OrderID
group by companyname, o.orderid
order by 1,2 desc 


select avg(maxsumme) from 
(
select companyname , max(rsumme) as maxsumme from #t1 group by companyname
) t



--Alfreds Futterkiste	10643	1086.00

select Companyname, sum(Total) from ku  group by companyname, orderid
order by 1, 3 desc




--A 201
--B  305

201+305 / 2









*/

set statistics io, time on --off
--logische Lesevorgänge: 6   Seiten
--in ms Dauer, CPU AUfwand
--Analyse und Kompilierzeit

select * from customers