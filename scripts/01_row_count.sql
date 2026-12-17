SELECT 'actor' AS bang, COUNT(*) AS so_dong FROM sakila.actor
UNION ALL SELECT 'address', COUNT(*) FROM sakila.address
UNION ALL SELECT 'category', COUNT(*) FROM sakila.category
UNION ALL SELECT 'city', COUNT(*) FROM sakila.city
UNION ALL SELECT 'country', COUNT(*) FROM sakila.country
UNION ALL SELECT 'customer', COUNT(*) FROM sakila.customer
UNION ALL SELECT 'film', COUNT(*) FROM sakila.film
UNION ALL SELECT 'film_actor', COUNT(*) FROM sakila.film_actor
UNION ALL SELECT 'film_category', COUNT(*) FROM sakila.film_category
UNION ALL SELECT 'film_text', COUNT(*) FROM sakila.film_text
UNION ALL SELECT 'inventory', COUNT(*) FROM sakila.inventory
UNION ALL SELECT 'language', COUNT(*) FROM sakila.language
UNION ALL SELECT 'payment', COUNT(*) FROM sakila.payment
UNION ALL SELECT 'rental', COUNT(*) FROM sakila.rental
UNION ALL SELECT 'staff', COUNT(*) FROM sakila.staff
UNION ALL SELECT 'store', COUNT(*) FROM sakila.store;
