SELECT category_name, title, rental_count, rn
FROM (
	SELECT c.name AS category_name, f.title AS title, COUNT(r.rental_id) AS rental_count, 
	ROW_NUMBER() OVER (
		PARTITION BY c.name
		ORDER BY COUNT(r.rental_id) DESC 
	) AS rn
	FROM category c
	JOIN film_category fc ON c.category_id = fc.category_id
	JOIN film f ON fc.film_id = f.film_id
	JOIN inventory i ON fc.film_id = i.film_id
	JOIN rental r ON i.inventory_id = r.inventory_id
	GROUP BY c.category_id, category_name, f.film_id, title
) AS t
WHERE rn <= 3;
