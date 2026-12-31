-- Olist | SQL Server | delivered orders with reviews and both delivery dates.
-- The original dashboard compares timestamps. This analysis compares calendar dates:
-- delivery on the promised day counts as on time, even after midnight.
WITH reviews AS (
    SELECT order_id, AVG(CAST(review_score AS FLOAT)) AS avg_score
    FROM dbo.order_reviews GROUP BY order_id
), delivery AS (
    SELECT DATEDIFF(day, o.order_estimated_delivery_date,
                        o.order_delivered_customer_date) AS days_late, r.avg_score
    FROM dbo.orders AS o
    JOIN reviews AS r ON r.order_id = o.order_id
    WHERE o.order_status = 'delivered' AND r.avg_score IS NOT NULL
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
), bands AS (
    SELECT CASE WHEN days_late <= 0 THEN 'On time or early' ELSE 'Late' END AS timing,
           CASE WHEN days_late <= 0 THEN 0 WHEN days_late <= 3 THEN 1
                WHEN days_late <= 7 THEN 4 ELSE 8 END AS band_start, avg_score
    FROM delivery
)
SELECT timing, band_start, COUNT(*) AS orders, ROUND(AVG(avg_score),2) AS mean_rating
FROM bands
GROUP BY GROUPING SETS ((timing,band_start),(timing),())
ORDER BY timing,band_start;
-- A NULL band_start denotes a subtotal. Both grouping columns NULL denote the whole cohort.
