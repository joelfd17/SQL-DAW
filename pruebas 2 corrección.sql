#1-¿Cuántos alquileres en total ha realizado el cliente Nancy Thomas?
select count(rental_id) from rental
inner join customer on rental.customer_id = customer.customer_id
where first_name="Nancy" and last_name="Thomas";

#2-¿Cuál es el record de alquileres de clientes?
/*cuento el númeor de alquileres por cliente y uso esos datos para obtener el máximo*/
select max(cuenta) as maximo from (
select count(rental_id) as cuenta from rental
group by customer_id) cuenta_alquileres;

#3-¿Cuál es el record de alquiler de películas?
/*cuento alquileres por película*/
select title, max(alquileres) from (
select count(rental_id) as alquileres from rental
inner join inventory on rental.inventory_id = inventory.inventory_id
inner join film on inventory.film_id = film.film_id
group by inventory.film_id) alquileres_pelicula;

#4-¿Cuánto ha gastado en alquileres de películas la cliente Nancy Thomas?
select sum(amount) from payment
inner join customer on customer.customer_id = rental.rental_id
where first_name="Nancy" and last_name="Thomas";

#5-¿Cuántas películas de Acción hay dadas de alta?
select count(film_id) from film_category
inner join category on category.category_id = film_category.category_id
where name = "Action";