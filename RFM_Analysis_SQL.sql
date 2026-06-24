CREATE TABLE CUSTOMER_RFM_FIXED AS

SELECT CustomerID,

       GREATEST(
           0,
           TRUNC(TO_DATE('09-12-2011','DD-MM-YYYY'))
           - TRUNC(MAX(InvoiceDate))
       ) AS Recency,

       COUNT(DISTINCT InvoiceNo) AS Frequency,

       ROUND(SUM(Quantity * UnitPrice),2) AS Monetary

FROM ONLINE_RETAIL_CLEAN

GROUP BY CustomerID;

SELECT MIN(Recency),
       MAX(Recency)
FROM CUSTOMER_RFM_FIXED;

SELECT COUNT(*)
FROM CUSTOMER_RFM_FIXED;


CREATE TABLE CUSTOMER_SEGMENTS_FINAL AS

WITH RFM_SCORES AS
(
    SELECT CustomerID,
           Recency,
           Frequency,
           Monetary,

           NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
           NTILE(5) OVER (ORDER BY Frequency) AS F_Score,
           NTILE(5) OVER (ORDER BY Monetary) AS M_Score

    FROM CUSTOMER_RFM_FIXED
)

SELECT CustomerID,
       Recency,
       Frequency,
       Monetary,
       R_Score,
       F_Score,
       M_Score,

       TO_CHAR(R_Score) ||
       TO_CHAR(F_Score) ||
       TO_CHAR(M_Score) AS RFM_SCORE,

       CASE
           WHEN R_Score >= 4 AND F_Score >= 4 AND M_Score >= 4
                THEN 'Champion'

           WHEN R_Score >= 3 AND F_Score >= 3 AND M_Score >= 3
                THEN 'Loyal Customer'

           WHEN R_Score >= 4 AND F_Score <= 2
                THEN 'Potential Loyalist'

           WHEN R_Score <= 2 AND F_Score >= 3
                THEN 'At Risk'

           ELSE 'Lost Customer'
       END AS CUSTOMER_SEGMENT

FROM RFM_SCORES;

SELECT COUNT(*)
FROM CUSTOMER_SEGMENTS_FINAL;

SELECT *
FROM CUSTOMER_SEGMENTS_FINAL;

SELECT *
FROM CUSTOMER_SEGMENTS_FINAL;