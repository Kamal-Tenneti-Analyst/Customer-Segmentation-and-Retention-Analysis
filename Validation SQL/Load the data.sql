IF DB_ID('RetailDB') IS NULL CREATE DATABASE RetailDB;
GO
USE RetailDB;
GO
DROP TABLE IF EXISTS StgS, StgC, Sales, Cancellations;
CREATE TABLE StgC (Invoice NVARCHAR(20), StockCode NVARCHAR(30), Description NVARCHAR(255),
  Quantity NVARCHAR(30), InvoiceDate NVARCHAR(30), Price NVARCHAR(30),
  CustomerID NVARCHAR(20), Country NVARCHAR(60));
SELECT * INTO StgS FROM StgC;
ALTER TABLE StgS ADD Revenue NVARCHAR(50);
GO
BULK INSERT StgS FROM 'F:\Product and business intelligence (BI) analytics\New Projects for Freelance\Project01-- Sales, segment and retention\Sales.csv' WITH (FORMAT='CSV', FIRSTROW=2, CODEPAGE='65001');
BULK INSERT StgC FROM 'F:\Product and business intelligence (BI) analytics\New Projects for Freelance\Project01-- Sales, segment and retention\cancellations.csv' WITH (FORMAT='CSV', FIRSTROW=2, CODEPAGE='65001');
GO
SET DATEFORMAT dmy;
SELECT Invoice, StockCode, Description, TRY_CAST(Quantity AS INT) Quantity,
  TRY_CAST(InvoiceDate AS DATETIME) InvoiceDate, TRY_CAST(Price AS DECIMAL(12,3)) Price,
  CustomerID, Country, TRY_CAST(TRY_CAST(Revenue AS FLOAT) AS DECIMAL(19,4)) Revenue
INTO Sales FROM StgS;
SELECT Invoice, StockCode, Description, TRY_CAST(Quantity AS INT) Quantity,
  TRY_CAST(InvoiceDate AS DATETIME) InvoiceDate, TRY_CAST(Price AS DECIMAL(12,3)) Price,
  CustomerID, Country
INTO Cancellations FROM StgC;