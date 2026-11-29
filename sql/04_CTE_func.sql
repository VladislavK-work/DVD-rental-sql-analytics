WITH total_spending AS (
	SELECT customer_id, SUM(amount) as total_spent
	FROM payment
	GROUP BY customer_id
),
avg_spending AS (
	SELECT AVG(total_spent) as avg_spent
	FROM total_spending
)
SELECT total_spending.customer_id, total_spending.total_spent, avg_spent
FROM avg_spending
CROSS JOIN total_spending
WHERE total_spent > avg_spent;
