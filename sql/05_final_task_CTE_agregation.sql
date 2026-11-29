WITH shop_total_revenue AS (
	SELECT s.store_id, SUM(p.amount) AS total_revenue
	FROM store s
	JOIN customer c ON s.store_id = c.store_id
	JOIN payment p ON c.customer_id = p.customer_id
	GROUP BY s.store_id
),
avg_shop_revenue AS (
	SELECT AVG(total_revenue) AS avg_revenue
	FROM shop_total_revenue str
)
SELECT shop_total_revenue.store_id, shop_total_revenue.total_revenue, ROUND(avg_revenue, 2) AS avg_revenue, ROUND((shop_total_revenue.total_revenue - avg_revenue),2) AS difference
FROM avg_shop_revenue
CROSS JOIN shop_total_revenue;
