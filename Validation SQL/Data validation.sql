-- 1. Customer coverage
SELECT CASE WHEN NULLIF(CustomerID,'') IS NULL THEN 'Missing' ELSE 'Known' END Grp,
  COUNT(*) Line_Count, SUM(Revenue) Rev
FROM Sales GROUP BY CASE WHEN NULLIF(CustomerID,'') IS NULL THEN 'Missing' ELSE 'Known' END;

-- 2. Customers in more than one country
SELECT CustomerID, COUNT(DISTINCT Country) Countries FROM Sales
WHERE CustomerID<>'' GROUP BY CustomerID HAVING COUNT(DISTINCT Country)>1;

-- 3. RFM base
SELECT CustomerID,
  DATEDIFF(DAY, MAX(InvoiceDate), '2011-12-10') Recency,
  COUNT(DISTINCT Invoice) Frequency, SUM(Revenue) Monetary
FROM Sales
WHERE CustomerID<>'' AND StockCode LIKE '[0-9][0-9][0-9][0-9][0-9]%'
  AND Invoice NOT IN ('581483','541431')
GROUP BY CustomerID ORDER BY Monetary DESC;