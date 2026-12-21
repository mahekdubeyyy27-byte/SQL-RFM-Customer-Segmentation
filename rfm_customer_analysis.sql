SHOW TABLES;
DESCRIBE superstore;
SELECT COUNT(*) AS Total_Records
FROM sales_data;
SELECT
    SUM(CUSTOMERNAME IS NULL OR TRIM(CUSTOMERNAME) = '') AS Missing_Customers,
    SUM(ORDERDATE IS NULL) AS Missing_Dates,
    SUM(SALES IS NULL) AS Missing_Sales
FROM superstore;
SELECT
    ORDERNUMBER,
    ORDERLINENUMBER,
    COUNT(*) AS Duplicate_Count
FROM superstore
GROUP BY ORDERNUMBER, ORDERLINENUMBER
HAVING COUNT(*) > 1;
SELECT
    STATUS,
    COUNT(*) AS Total_Orders
FROM superstore
GROUP BY STATUS
ORDER BY Total_Orders DESC;
SELECT *
FROM customer_rfm
ORDER BY Monetary DESC;
CREATE TABLE customer_rfm_scores AS

SELECT
    CUSTOMERNAME,
    Recency,
    Frequency,
    Monetary,

    NTILE(5) OVER (
        ORDER BY Recency DESC
    ) AS R_Score,

    NTILE(5) OVER (
        ORDER BY Frequency ASC
    ) AS F_Score,

    NTILE(5) OVER (
        ORDER BY Monetary ASC
    ) AS M_Score

FROM customer_rfm;
SELECT *
FROM customer_rfm_scores
ORDER BY R_Score DESC;
CREATE TABLE customer_segments AS

SELECT
    CUSTOMERNAME,
    Recency,
    Frequency,
    Monetary,
    R_Score,
    F_Score,
    M_Score,

    CASE

        WHEN R_Score >= 4
         AND F_Score >= 4
         AND M_Score >= 4
        THEN 'Champions'

        WHEN F_Score >= 4
         AND R_Score >= 3
        THEN 'Loyal Customers'

        WHEN R_Score <= 2
         AND (F_Score >= 3 OR M_Score >= 3)
        THEN 'At Risk'

        WHEN R_Score >= 4
         AND F_Score <= 2
        THEN 'New Customers'

        ELSE 'Potential Customers'

    END AS Customer_Segment

FROM customer_rfm_scores;
SELECT
    Customer_Segment,
    COUNT(*) AS Total_Customers,
    ROUND(SUM(Monetary), 2) AS Total_Revenue,
    ROUND(AVG(Monetary), 2) AS Average_Spending

FROM customer_segments

GROUP BY Customer_Segment

ORDER BY Total_Revenue DESC;
SHOW TABLES;
SELECT *
FROM customer_rfm_scores;
SELECT *
FROM customer_rfm_scores
LIMIT 10;
