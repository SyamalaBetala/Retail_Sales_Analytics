USE Retail_Sales_Analytics;
GO

/* =========================================
1 — Check Current Indexes
=========================================*/

SELECT
    t.name AS Table_Name,
    i.name AS Index_Name,
    i.type_desc AS Index_Type,
    c.name AS Column_Name
FROM sys.indexes i
JOIN sys.tables t
    ON i.object_id = t.object_id
JOIN sys.index_columns ic
    ON i.object_id = ic.object_id
   AND i.index_id = ic.index_id
JOIN sys.columns c
    ON ic.object_id = c.object_id
   AND ic.column_id = c.column_id
WHERE t.name IN
(
'Customers_Raw',
'Orders_Raw',
'Order_Items_Raw',
'Products_Raw',
'Payments_Raw'
)
ORDER BY
t.name,
i.name;



/* =========================================
2 — Execution Plan Using Existing Index
=========================================*/

SET SHOWPLAN_ALL ON;
GO

SELECT *
FROM Orders_Raw
WHERE customer_id='00012a2ce6f8dcda20d059ce98491703';

GO
SET SHOWPLAN_ALL OFF;

/* =========================================
3 — Create a Nonclustered Index
=========================================*/
CREATE NONCLUSTERED INDEX IX_Orders_Customer
ON Orders_Raw(customer_id);


/* =========================================
4 — Verify Index Usage
=========================================*/
SET SHOWPLAN_ALL ON;
GO

SELECT *
FROM Orders_Raw
WHERE customer_id='00012a2ce6f8dcda20d059ce98491703';

GO
SET SHOWPLAN_ALL OFF;


/* =========================================
5 — Measure Logical Reads
=========================================*/

SET STATISTICS IO ON;

SELECT *
FROM Orders_Raw
WHERE customer_id='00012a2ce6f8dcda20d059ce98491703';

SET STATISTICS IO OFF;


/* =========================================
6 — Measure Execution Time
=========================================*/
SET STATISTICS TIME ON;

SELECT *
FROM Orders_Raw
WHERE customer_id='00012a2ce6f8dcda20d059ce98491703';

SET STATISTICS TIME OFF;


/* =========================================
7 — Compare SARGable vs Non-SARGable Query
=========================================*/

--BAD QUERY
SELECT *
FROM Orders_Raw
WHERE YEAR(order_purchase_timestamp)=2018;

--GOOD QUERY

SELECT *
FROM Orders_Raw
WHERE order_purchase_timestamp >= '2018-01-01'
AND order_purchase_timestamp < '2019-01-01';


/* =========================================
8 — Create Composite Index
=========================================*/

CREATE NONCLUSTERED INDEX IX_OrderStatus_Date
ON Orders_Raw(order_status,order_purchase_timestamp);



/* =========================================
9 — Test Composite Index
=========================================*/

SELECT *
FROM Orders_Raw
WHERE order_status='delivered'
AND order_purchase_timestamp>='2018-01-01';

/* =========================================
10 — Find Missing Index Suggestions
=========================================*/

SELECT
    migs.avg_total_user_cost,
    migs.avg_user_impact,
    mid.statement AS Table_Name,
    mid.equality_columns,
    mid.inequality_columns,
    mid.included_columns
FROM sys.dm_db_missing_index_group_stats migs
JOIN sys.dm_db_missing_index_groups mig
    ON migs.group_handle = mig.index_group_handle
JOIN sys.dm_db_missing_index_details mid
    ON mig.index_handle = mid.index_handle
ORDER BY
migs.avg_user_impact DESC;


/*=========================================================
OBSERVATIONS



---------------------------------------------------------
Query 1 – Check Current Indexes
---------------------------------------------------------

- Verified the existing indexes on the project tables.
- Orders_Raw contains two Nonclustered Indexes:
    • IX_Orders_Customer on customer_id
    • IX_OrderStatus_Date on (order_status, order_purchase_timestamp)
- These indexes help SQL Server retrieve data more efficiently.


---------------------------------------------------------
Query 2 – Execution Plan Using Existing Index
---------------------------------------------------------

- SQL Server used an Index Seek instead of a Table Scan.
- The optimizer utilized IX_Orders_Customer to locate matching rows.
- A RID Lookup was performed because SELECT * required additional columns not stored in the index.
- Nested Loops were used since only a few rows matched the filter.
- Overall execution plan was efficient.


---------------------------------------------------------
Query 3 – Create Nonclustered Index
---------------------------------------------------------

- Created a Nonclustered Index on customer_id.
- This index improves customer-based searches.
- In this project, the index already existed, so this query served as a learning example.



---------------------------------------------------------
Query 4 – Verify Index Usage
---------------------------------------------------------

- SQL Server successfully used the customer_id index.
- Query execution relied on an Index Seek instead of scanning the entire table.
- This confirms that proper indexing improves lookup performance.


---------------------------------------------------------
Query 5 – SET STATISTICS IO
---------------------------------------------------------

- Used SET STATISTICS IO to measure logical reads.
- Logical reads represent the number of data pages SQL Server accessed.
- Lower logical reads generally indicate better query performance.
- Useful for comparing queries before and after indexing.




---------------------------------------------------------
Query 6 – SET STATISTICS TIME
---------------------------------------------------------

- Used SET STATISTICS TIME to measure CPU time and total execution time.
- Helps evaluate overall query efficiency.
- Lower execution time indicates better optimization.




---------------------------------------------------------
Query 7 – SARGable vs Non-SARGable Queries
---------------------------------------------------------

- Compared a Non-SARGable query with a SARGable query.
- Using YEAR(order_purchase_timestamp) forces SQL Server to evaluate every row, preventing efficient index usage.
- Using a date range allows SQL Server to directly use the index.
- SARGable queries are faster and should always be preferred on indexed columns.




---------------------------------------------------------
Query 8 – Create Composite Index
---------------------------------------------------------

- Created a Composite Index on (order_status, order_purchase_timestamp).
- Composite indexes improve queries filtering by multiple columns.
- The order of columns in a composite index is important for performance.



---------------------------------------------------------
Query 9 – Test Composite Index
---------------------------------------------------------

- SQL Server successfully utilized the composite index.
- Filtering by both order_status and order_purchase_timestamp became more efficient.
- Composite indexes reduce unnecessary page reads and improve query performance.



---------------------------------------------------------
Query 10 – Missing Index Suggestions
---------------------------------------------------------

- Used SQL Server Dynamic Management Views (DMVs) to identify potential missing indexes.
- Missing index recommendations are generated based on query workload.
- Suggested indexes should always be reviewed before implementation to avoid unnecessary storage and maintenance costs.



=========================================================*/

