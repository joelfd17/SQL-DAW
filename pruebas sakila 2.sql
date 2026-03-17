#1-¿Cuántos alquileres en total ha realizado el cliente Nancy Thomas?
SELECT COUNT(*) AS total_alquileres
FROM rental r
JOIN customer c ON r.customer_id = c.customer_id
WHERE c.first_name = 'Nancy' AND c.last_name = 'Thomas';

#2-¿Cuál es el record de alquileres de clientes?
SELECT c.customer_id, c.first_name, c.last_name, COUNT(r.rental_id) AS total_alquileres
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_alquileres DESC
LIMIT 1;

#3-¿Cuál es el record de alquiler de películas?
SELECT f.film_id, f.title, COUNT(r.rental_id) AS total_alquileres
FROM film f
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY f.film_id, f.title
ORDER BY total_alquileres DESC
LIMIT 1;

#4-¿Cuánto ha gastado en alquileres de películas la cliente Nancy Thomas?
SELECT SUM(p.amount) AS total_gastado
FROM payment p
JOIN rental r ON p.rental_id = r.rental_id
JOIN customer c ON r.customer_id = c.customer_id
WHERE c.first_name = 'Nancy' AND c.last_name = 'Thomas';

#5-¿Cuántas películas de Acción hay dadas de alta?
SELECT COUNT(*) AS total_accion
FROM film f
JOIN film_category fc ON f.film_id = fc.film_id
JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action';

#6-¿Cuántas películas hay disponibles para alquilar en el local de la localidad de Lethbridge?
SELECT COUNT(i.inventory_id) AS total_disponibles
FROM inventory i
JOIN store s ON i.store_id = s.store_id
JOIN address a ON s.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id
WHERE c.city = 'Lethbridge'
  AND i.inventory_id NOT IN (
      SELECT inventory_id
      FROM rental
      WHERE return_date IS NULL
  );

#7-¿Hay algún local donde alquilar películas en la localidad de Gijón?
SELECT COUNT(*) AS total_locales
FROM store s
JOIN address a ON s.address_id = a.address_id
JOIN city c ON a.city_id = c.city_id
WHERE c.city = 'Gijon';

#8-¿Cuántas veces se ha alquilado la película con menos alquileres de la localidad de Lethbridge?
SELECT MIN(total) AS menos_alquilada
FROM (
    SELECT i.film_id, COUNT(r.rental_id) AS total
    FROM inventory i
    JOIN store s ON i.store_id = s.store_id
    JOIN address a ON s.address_id = a.address_id
    JOIN city c ON a.city_id = c.city_id
    LEFT JOIN rental r ON i.inventory_id = r.inventory_id
    WHERE c.city = 'Lethbridge'
    GROUP BY i.film_id
) AS subconsulta;

