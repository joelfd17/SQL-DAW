#Actores que han hecho alguna pelicula (no devolver titulo)
#¿Cuántas películas ha hecho cada actor?
select actor.first_name, actor.last_name, count(film_actor.film_id)
from film_actor
inner join actor on actor.actor_id = film_actor.actor_id
group by actor.actor_id;

#Películas en las que participa algún actor (no devolver el nombre del actor)
#¿Cuántos actores actuán en cada película?
select film.title, count(film_actor.actor_id)
from film_actor
inner join film on film_actor.film_id = film.film_id
group by film.film_id;

#Películas en las que participan las actrices que se llaman penelope
#Devuelve solo el título de la película
select film.title Película, actor.first_name
from film_actor p
inner join actor on p.actor_id = actor.actor_id
inner join film on p.film_id = film.film_id
where actor.first_name = "penelope";

#1.¿Cuántas películas están dadas de alta?
SELECT COUNT(*) AS total_peliculas
FROM film;

#2.¿Cuántas películas existen cuyo título empieza por la letra M?
SELECT COUNT(*) AS peliculas_con_m
FROM film
WHERE title LIKE 'M%';

#3.Devuelve el listado de películas que cumplen el criterior establecido en el punto anterior ordenado por título descendentemente.
SELECT title
FROM film
WHERE title LIKE 'M%'
ORDER BY title DESC;

#4.¿Cuántos actores hay?
SELECT COUNT(*) AS total_actores
FROM actor;

#5.¿Cuántos actores hay por película?
SELECT f.title, COUNT(fa.actor_id) AS cantidad_actores
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.film_id, f.title
ORDER BY f.title;

#6.¿Cuántos actores hay cuyo nombre empieza por M?
SELECT COUNT(*) AS actores_con_m
FROM actor
WHERE first_name LIKE 'M%';

#7.Muestra el listado de actores que cumplen el criterio especificado en el punto anterior ordenados por apellido ascendentemente y por nombre descendentemente.
SELECT first_name, last_name
FROM actor
WHERE first_name LIKE 'M%'
ORDER BY last_name ASC, first_name DESC;

#8.Muestra el listado de títulos de películas en las que participan actores cuyas iniciales sean JJ.
SELECT DISTINCT f.title
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
JOIN actor a ON fa.actor_id = a.actor_id
WHERE a.first_name LIKE 'J%'
  AND a.last_name LIKE 'J%'
ORDER BY f.title;


