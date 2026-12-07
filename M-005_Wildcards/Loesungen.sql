-- ############################################################
-- MODUL M-005
-- LIKE UND WILDCARDS
-- ############################################################

USE Northwind;
GO

-- ------------------------------------------------------------
-- Aufgabe 1: Kundennamen beginnen mit B
-- ------------------------------------------------------------
-- LIKE ermöglicht die Suche nach Zeichenmustern.
-- % steht für beliebig viele Zeichen.

SELECT
    CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE 'B%';
GO


-- ------------------------------------------------------------
-- Aufgabe 2: Städte enden mit n
-- ------------------------------------------------------------
-- %n bedeutet:
-- Beliebige Zeichen, gefolgt vom Buchstaben n.
-- DISTINCT verhindert doppelte Städtenamen.

SELECT DISTINCT
    City
FROM dbo.Customers
WHERE City LIKE '%n';
GO


-- ------------------------------------------------------------
-- Aufgabe 3: Produkte enthalten ch im Namen
-- ------------------------------------------------------------
-- %ch% findet die Zeichenfolge ch
-- an beliebiger Position im Produktnamen.

SELECT
    ProductName
FROM dbo.Products
WHERE ProductName LIKE '%ch%';
GO


-- ------------------------------------------------------------
-- Aufgabe 4: Kundencodes beginnen mit A
-- ------------------------------------------------------------
-- Das Suchmuster A% findet alle Werte,
-- deren erstes Zeichen A ist.

SELECT
    CustomerID
FROM dbo.Customers
WHERE CustomerID LIKE 'A%';
GO


-- ------------------------------------------------------------
-- Aufgabe 5: Kundennamen beginnen mit A, B oder C
-- ------------------------------------------------------------
-- [A-C] definiert einen Zeichenbereich.
-- Das erste Zeichen muss A, B oder C sein.
-- % erlaubt beliebige weitere Zeichen.

SELECT
    CompanyName
FROM dbo.Customers
WHERE CompanyName LIKE '[A-C]%';
GO
