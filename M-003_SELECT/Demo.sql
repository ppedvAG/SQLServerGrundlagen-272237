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
SELECT DISTINCT
    Country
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
