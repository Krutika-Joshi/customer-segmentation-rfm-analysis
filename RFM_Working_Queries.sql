CREATE TABLE CUSTOMER_RFM AS
SELECT CustomerID,

       ROUND(
           TO_DATE('09-12-2011','DD-MM-YYYY')
           - MAX(InvoiceDate)
       ) AS Recency,

       COUNT(DISTINCT InvoiceNo) AS Frequency,

       ROUND(SUM(Quantity * UnitPrice),2) AS Monetary

FROM ONLINE_RETAIL_CLEAN
GROUP BY CustomerID;

SELECT COUNT(*)
FROM CUSTOMER_RFM;

SELECT MIN(Recency), MAX(Recency)
FROM CUSTOMER_RFM;

SELECT MAX(InvoiceDate)
FROM ONLINE_RETAIL_CLEAN;

SELECT MIN(Frequency),
       MAX(Frequency)
FROM CUSTOMER_RFM;

SELECT MIN(Monetary),
       MAX(Monetary)
FROM CUSTOMER_RFM;

SELECT CustomerID,
       Frequency,
       NTILE(5) OVER (ORDER BY Frequency) AS F_Score
FROM CUSTOMER_RFM;

SELECT CustomerID,
       Recency,
       NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score
FROM CUSTOMER_RFM;

SELECT CustomerID,
       Recency,
       NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score
FROM CUSTOMER_RFM
ORDER BY Recency;



SELECT CustomerID,
       Recency,
       Frequency,
       Monetary,

       NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,

       NTILE(5) OVER (ORDER BY Frequency) AS F_Score,

       NTILE(5) OVER (ORDER BY Monetary) AS M_Score

FROM CUSTOMER_RFM;


WITH RFM_SCORES AS
(
    SELECT CustomerID,
           Recency,
           Frequency,
           Monetary,

           NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
           NTILE(5) OVER (ORDER BY Frequency) AS F_Score,
           NTILE(5) OVER (ORDER BY Monetary) AS M_Score

    FROM CUSTOMER_RFM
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
       TO_CHAR(M_Score) AS RFM_SCORE

FROM RFM_SCORES;



WITH RFM_SCORES AS
(
    SELECT CustomerID,
           Recency,
           Frequency,
           Monetary,

           NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
           NTILE(5) OVER (ORDER BY Frequency) AS F_Score,
           NTILE(5) OVER (ORDER BY Monetary) AS M_Score

    FROM CUSTOMER_RFM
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




WITH RFM_SCORES AS
(
    SELECT CustomerID,
           NTILE(5) OVER (ORDER BY Recency DESC) AS R_Score,
           NTILE(5) OVER (ORDER BY Frequency) AS F_Score,
           NTILE(5) OVER (ORDER BY Monetary) AS M_Score
    FROM CUSTOMER_RFM
)

SELECT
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
    END AS CUSTOMER_SEGMENT,

    COUNT(*) AS CUSTOMER_COUNT

FROM RFM_SCORES

GROUP BY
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
    END;