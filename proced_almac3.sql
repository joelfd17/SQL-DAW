# 1.Total de alquileres por película para un actor.
delimiter //

create procedure total_alquileres_actor (
in p_actor_id int
)
begin
select film.title, count(rental.rental_id) as total_alquileres
from actor
inner join film_actor on actor.actor_id = film_actor.actor_id
inner join film on film_actor.film_id = film.film_id
inner join inventory on film.film_id = inventory.film_id
inner join rental on inventory.film_id = rental.inventory_id
where actor.actor_id = p_actor_id
group by film.title;
end //

delimiter ;
call total_alquileres_actor(1);


# 2.Suma de duraciones de películas por categoría.
delimiter //

create procedure suma_duracion_por_categoria ()
begin
select category.name, sum(film_length) as suma_duracion
from category
inner join film_category on category.category_id = film_category.category_id
inner join film on film_category.film_id = film.film_id
group by category.name;
end //

delimiter ;
call suma_duracion_por_categoria();


# 3.Número de actores que han trabajado en películas de un idioma determinado. 
delimiter //

create procedure numero_actores_por_idioma (
in p_idioma varchar(20)
)
begin
select language.name, count(distinct actor.actor_id) as numero_actores
from language
inner join film on language.language_id = film.language_id
inner join film_actor on film.film_id = film_actor.film_id
inner join actor on film_actor.actor_id = actor.actor_id
where language.name = p_idioma
group by language.name;
end //

delimiter ;
call numero_actores_por_idioma("english");


# 4.Cuántas películas tienen duración superior a un umbral para un actor determinado.
delimiter //

create procedure peliculas_largas_actor (
in p_actor_id int,
in p_duracion_minima int
)
begin
select count(film.film_id) as peliculas_superiores
from actor
inner join film_actor on actor.actor_id = film_actor.actor_id
inner join film on film_actor.film_id = film.film_id
where actor.actor_id = p_actor_id
and film.length > p_duracion_minima;
end //

delimiter ;
call peliculas_largas_actor(5, 120);


# 5.Coste total estimado de reposición para una categoría determinada.
delimiter //

create procedure coste_reposicion_categoria (
in p_categoria varchar(50)
)
begin
select category.name, sum(film.replacement_cost) as coste_total
from category
inner join film_category on category.category_id = film_category.category_id
inner join film on film_category.film_id = film.film_id
where category.name = p_categoria
group by category.name;
end //

delimiter ;
call coste_reposicion_categoria('action');


# 6.Cuántas películas están alquiladas para una categoría determinada.
delimiter //

create procedure peliculas_alquiladas_categoria (
in p_categoria varchar(50)
)
begin
select count(rental.rental_id) as peliculas_alquiladas
from category
inner join film_category on category.category_id = film_category.category_id
inner join film on film_category.film_id = film.film_id
inner join inventory on film.film_id = inventory.film_id
inner join rental on inventory.inventory_id = rental.inventory_id
where category.name = p_categoria
and rental.return_date is null;
end //

delimiter ;
call peliculas_alquiladas_categoria('action');