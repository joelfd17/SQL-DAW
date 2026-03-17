# 1.Unidades de películas disponibles para alquilar.
delimiter //

create procedure UnidadesDisponibles (
in p_pelicula_id int,
out p_total_unidades int
)
begin
select count(*)
into p_total_unidades
from inventory
where inventory.film_id = p_pelicula_id
and inventory.inventory_id not in (
select rental.inventory_id
from rental
where rental.return_date is null
 );
 end //
 
 delimiter ;
 
 call UnidadesDisponibles(1, @stock);

 select @stock as "Unidades Disponibles";
 
 
 # 2.Número de títulos de películas para alquilar en total
 delimiter //
 
 create procedure NumeroTotalTitulos (
 out p_total_titulos int
 )
 begin
 select count(*)
 into p_total_titulos
 from film;
 end //
 
 delimiter ;
 
 call NumeroTotalTitulos(@total);
 select @total as "Total de Películas";
 
 
 # 3.Número de películas por actor
 delimiter // 
 
 create procedure NumeroPeliculasActor (
 in p_actor_id int,
 out p_total_peliculas int
 )
 begin
 select count(*)
 into p_total_peliculas
 from film_actor
 where actor_id = p_actor_id;
 end //
 
 delimiter ;
 
 call NumeroPeliculasActor(5, @total);
 select @total as "Numero de peliculas por actor";
 
 
 # 4.Duración mínima de película según categoría
 delimiter //
 
 create procedure DuracionMinima (
 in p_nombre_categoria varchar(25),
 out p_resultado_minimo int
 )
 begin
 select min(film_lenght)
 into p_resultado_minimo
 from film
 inner join film_category on film.film_id = film_category.film_id
 inner join category on film_category.category_id = category.category_id
 where category.name = p_nombre_categoria;
 end //
 
 delimiter ;
 
CALL DuracionMinima('Action', @min_action);
SELECT @min_action AS 'Duración mínima en Acción';