USE Retail_Sales_Analytics;
GO

/*=========================================================
                REVIEW ANALYSIS
=========================================================*/

--=========================================================
-- 1. Total Reviews
--=========================================================

SELECT
    COUNT(*) AS Total_Reviews
FROM Order_Reviews;


--=========================================================
-- 2. Average Review Score
--=========================================================

SELECT
    ROUND(AVG(CAST(review_score AS DECIMAL(5,2))),2)
    AS Average_Review_Score
FROM Order_Reviews;


--=========================================================
-- 3. Review Score Distribution
--=========================================================

SELECT
    review_score,
    COUNT(*) AS Total_Reviews
FROM Order_Reviews
GROUP BY review_score
ORDER BY review_score;


--=========================================================
-- 4. Percentage Distribution of Review Scores
--=========================================================

SELECT
    review_score,
    COUNT(*) AS Total_Reviews,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM Order_Reviews),
        2
    ) AS Percentage
FROM Order_Reviews
GROUP BY review_score
ORDER BY review_score;


--=========================================================
-- 5. Positive vs Negative Reviews
-- Positive : 4 & 5
-- Neutral  : 3
-- Negative : 1 & 2
--=========================================================

SELECT
    CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS Review_Category,

    COUNT(*) AS Total_Reviews
FROM Order_Reviews
GROUP BY
CASE
        WHEN review_score >= 4 THEN 'Positive'
        WHEN review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
END
ORDER BY Total_Reviews DESC;


--=========================================================
-- 6. Reviews by Year
--=========================================================

SELECT
    YEAR(review_creation_date) AS Review_Year,
    COUNT(*) AS Total_Reviews
FROM Order_Reviews
GROUP BY YEAR(review_creation_date)
ORDER BY Review_Year;


--=========================================================
-- 7. Reviews by Month
--=========================================================

SELECT
    YEAR(review_creation_date) AS Review_Year,
    MONTH(review_creation_date) AS Review_Month,
    COUNT(*) AS Total_Reviews
FROM Order_Reviews
GROUP BY
    YEAR(review_creation_date),
    MONTH(review_creation_date)
ORDER BY
    Review_Year,
    Review_Month;


--=========================================================
-- 8. Ranking Review Scores
--=========================================================

SELECT
    review_score,
    COUNT(*) AS Total_Reviews,

    RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Review_Rank
FROM Order_Reviews
GROUP BY review_score
ORDER BY Review_Rank;


--=========================================================
-- 9. Dense Ranking
--=========================================================

SELECT
    review_score,
    COUNT(*) AS Total_Reviews,

    DENSE_RANK() OVER
    (
        ORDER BY COUNT(*) DESC
    ) AS Dense_Review_Rank
FROM Order_Reviews
GROUP BY review_score
ORDER BY Dense_Review_Rank;


--=========================================================
-- 10. Reviews Containing Comments
--=========================================================

SELECT
    COUNT(*) AS Reviews_With_Comments
FROM Order_Reviews
WHERE review_comment_message IS NOT NULL;


/*=========================================================
                    OBSERVATIONS
===========================================================

1. The dataset contains 99,224 customer reviews with an
   average review score of 4.09 out of 5, indicating
   generally high customer satisfaction.

2. Review score 5 is the most common rating with
   57,328 reviews (57.78%), followed by review score 4
   with 19,142 reviews (19.29%).

3. Negative reviews (ratings 1 and 2) account for
   14,575 reviews (approximately 14.69%), while
   positive reviews (ratings 4 and 5) account for
   76,470 reviews (approximately 77.07%).

4. Review activity increased significantly from
   42,735 reviews in 2017 to 56,164 reviews in 2018,
   reflecting business growth.

5. The highest number of reviews was recorded in
   August 2018 (8,987 reviews), indicating increased
   customer activity during that period.

6. Only 40,968 reviews contain written comments,
   suggesting that many customers prefer providing
   ratings without additional feedback.

7. Since each review score has a unique review count,
   RANK() and DENSE_RANK() produce identical rankings.

Business Insight:
Customer satisfaction is generally strong, with more than
three-fourths of reviews being positive. However, analyzing
the written comments associated with negative reviews could
help identify recurring issues and improve customer
experience.


=======================================================*/