
WITH most_recent_purchase AS (
    SELECT 
        Customer_ID,
        MAX(InvoiceDate) AS most_recent_purchase,
        COUNT(DISTINCT Invoice) AS frequency,
        SUM(Quantity * Price) AS monetary
    FROM online_retail
    WHERE 
        Customer_ID <> 0 
        AND Invoice NOT LIKE 'C%'
    GROUP BY Customer_ID
), 
overall_latest_date AS (
    SELECT MAX(most_recent_purchase) AS max_purchase_date
    FROM most_recent_purchase
),
rfm_base AS (
    SELECT 
        l.Customer_ID,
        l.most_recent_purchase,
        l.frequency,
        l.monetary,
        DATEDIFF(o.max_purchase_date, l.most_recent_purchase) AS recency
    FROM most_recent_purchase l
    CROSS JOIN overall_latest_date o
),
score AS (
    SELECT
        Customer_ID,
        recency,
        frequency,
        monetary,
        NTILE(5) OVER (ORDER BY recency DESC) AS recency_score,
        NTILE(5) OVER (ORDER BY frequency ASC) AS frequency_score,
        NTILE(5) OVER (ORDER BY monetary ASC) AS monetary_score
    FROM rfm_base
),
segmentation AS (
    SELECT
        Customer_ID,
        recency,
        frequency,
        monetary,
        CONCAT(recency_score, frequency_score, monetary_score) AS rfm_cell,
        CASE
            WHEN CONCAT(recency_score, frequency_score, monetary_score) IN ('555','554','545','544','455','454') THEN 'Champion'
            WHEN recency_score >= 4 AND frequency_score >= 4 THEN 'Loyal Customer'
            WHEN monetary_score >= 4 THEN 'Big Spender'
            WHEN recency_score = 5 THEN 'New Customer'
            WHEN recency_score <= 2 THEN 'At Risk'
            ELSE 'Need Attention'
        END AS customer_segment
    FROM score
)

SELECT 
    customer_segment,
    COUNT(*) AS number_of_customers,
    ROUND( COUNT(*) * 100.0 / (SELECT COUNT(*) FROM segmentation), 1) AS percent_of_total,
    ROUND(AVG(monetary), 2) AS avg_spend
FROM segmentation
GROUP BY customer_segment
ORDER BY number_of_customers DESC;