-- BikeStore | SQL Server | Run in the database containing the three dbo tables.
-- From the original notebook: order lines contribute value, orders contribute volume.
SELECT
    YEAR(O.Order_date) AS SalesYear,
    COUNT(DISTINCT O.Order_id) AS CompletedOrders,
    SUM(I.Quantity * I.Price * (1 - I.Discount)) AS CompletedNetSales
FROM dbo.Orders AS O
INNER JOIN dbo.Order_Items AS I
    ON O.Order_id = I.Order_id
WHERE O.Order_status = 4
GROUP BY YEAR(O.Order_date)
ORDER BY SalesYear;

-- Portfolio extension: reconcile all order values with completed sales.
WITH per_order AS (
    SELECT o.Order_id, o.Store_id, o.Order_status,
           SUM(i.Quantity * i.Price) AS gross,
           SUM(i.Quantity * i.Price * (1 - i.Discount)) AS net
    FROM dbo.Orders AS o
    JOIN dbo.Order_Items AS i ON o.Order_id = i.Order_id
    GROUP BY o.Order_id, o.Store_id, o.Order_status
)
SELECT CASE WHEN GROUPING(s.Store_name) = 1 THEN 'All stores' ELSE s.Store_name END AS store,
       COUNT(*) AS orders, SUM(gross) AS gross_value,
       SUM(gross - net) AS discounts, SUM(net) AS net_order_value,
       SUM(CASE WHEN Order_status = 4 THEN 1 ELSE 0 END) AS completed_orders,
       SUM(CASE WHEN Order_status = 4 THEN net ELSE 0 END) AS completed_net_sales
FROM per_order AS p
JOIN dbo.Stores AS s ON p.Store_id = s.Store_id
GROUP BY ROLLUP(s.Store_name)
ORDER BY completed_net_sales DESC;
