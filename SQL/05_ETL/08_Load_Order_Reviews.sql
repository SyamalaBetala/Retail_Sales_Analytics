USE Retail_Sales_Analytics;
GO

/*=========================================================
                LOAD ORDER REVIEWS
=========================================================*/

-- Check duplicate review_ids

SELECT
    review_id,
    COUNT(*) AS Duplicate_Count
FROM Order_Reviews_Raw
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY Duplicate_Count DESC;

-- Inspect one duplicate review_id

SELECT *
FROM Order_Reviews_Raw
WHERE review_id = '00130cbe1f9d422698c812ed8ded1919';


--VERIFY COMPOSITE KEY UNIQUENESS

SELECT
    review_id,
    order_id,
    COUNT(*) AS Duplicate_Count
FROM Order_Reviews_Raw
GROUP BY
    review_id,
    order_id
HAVING COUNT(*) > 1;

--LOAD DATA

INSERT INTO Order_Reviews
(
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
)
SELECT
    review_id,
    order_id,
    review_score,
    review_comment_title,
    review_comment_message,
    review_creation_date,
    review_answer_timestamp
FROM Order_Reviews_Raw;
GO

SELECT COUNT(*) AS Total_Reviews
FROM Order_Reviews;

SELECT *
FROM Order_Reviews;


/*
=========================================================
                    OBSERVATIONS
=========================================================

1. During loading, SQL Server reported a PRIMARY KEY violation
   because review_id contained duplicate values.

2. Investigation identified 791 duplicate review_ids in the
   source dataset.

3. Sample analysis showed that the same review_id can be
   associated with different order_ids, indicating that
   review_id alone is not unique.

4. The uniqueness of the data was verified using the
   composite key (review_id, order_id), which returned
   no duplicate records.

5. The Order_Reviews table was redesigned to use the
   composite primary key (review_id, order_id).

6. After updating the table structure, all 99,224 review
   records were successfully loaded.

ETL Result:
The table design was modified to match the actual source
data while preserving referential integrity.
*/