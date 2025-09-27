WITH total_cost_year AS (select 
    c.first_name,
    o.order_date,
    SUM(o.total_order_cost) AS total
from customers AS c
INNER JOIN orders AS o 
    ON c.id = o.cust_id
GROUP BY c.first_name, o.order_date),
total_rank AS (
    SELECT
        first_name,
        order_date,
        total,
        dense_rank() OVER (
            PARTITION BY first_name
            ORDER BY total DESC
        ) AS rank_by_date
    FROM total_cost_year
)

SELECT 
    first_name,
    order_date,
    total
FROM total_rank
WHERE rank_by_date = 1
