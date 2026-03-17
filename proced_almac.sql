# 1. Listar películas por categoría
delimiter //

create procedure listar_peliculas_por_categoria ( 
in p_categoria varchar(50)
)
begin
select film.film_id,
	   film.title,
	   film.description,
       film.release_year,
       film.rating
from film
inner join film_category on film.film_Id = film_category.film_id
inner join category on film_category.category_id = category.category_id
where category.name = p_categoria
order by film.title;
end //

delimiter ;

call listar_peliculas_por_categoria('Action');


# 2. Calcular el gasto total de un cliente
delimiter //

create procedure gasto_total_cliente (
in p_customer_id int
)
begin
select customer.customer_id,
concat(customer.first_name, " " , customer.last_name) as nombre_cliente,
ifnull(sum(payment.amount), 0) as total_gastado
from customer
left join payment on customer.customer_id = payment.customer_id
where customer.customer_id = p_customer_id
group by customer.customer_id, customer.first_name, customer.last_name;
end //

delimiter ;

call calcular_gasto_total_cliente(1);


# 3. Registrar un alquiler de película
delimiter // 

create procedure registrar_alquiler (
in p_customer_id int,
in p_inventory_id int,
in p_staff_id int
)
begin
insert into rental (
rental_date,
inventory_id,
customer_id,
return_date,
staff_id
)
values (
now(),
p_inventory_id,
p_customer_id,
null,
p_staff_id
);
end //

delimiter ;

call registrar_alquiler(1, 5, 1);


# 4. Obtener actores que han trabajado en más de N películas
delimiter //

create procedure actores_n_peliculas (
in p_numero int
)
begin
select actor.actor_id,
       actor.first_name,
       actor.last_name,
	   count(film_actor.film_id) as total_peliculas
from actor
inner join film_actor
on actor.actor_id = film_actor.actor_id
group by actor.actor_id, actor.first_name, actor.last_name
having count(film_actor.film_id) > p_numero
order by total_peliculas desc;
end //

delimiter ;

call actores_mas_de_n_peliculas(30);


# 5. Actualizar el correo de un cliente
delimiter //

create procedure actualizar_email_cliente (
    in p_customer_id int,
    in p_nuevo_email varchar(100)
)
begin
    update customer
    set email = p_nuevo_email
    where customer_id = p_customer_id;
end //

delimiter ;

call actualizar_email_cliente(1, 'nuevoemail@email.com');


# 6. Listar películas disponibles en una tienda
delimiter //

create procedure listar_peliculas_disponibles_tienda (
    in p_store_id int
)
begin
    select distinct film.film_id,
           film.title,
           film.release_year,
           film.rating
    from inventory
    inner join film 
        on inventory.film_id = film.film_id
    left join rental 
        on inventory.inventory_id = rental.inventory_id
        and rental.return_date is null
    where inventory.store_id = p_store_id
      and rental.rental_id is null
    order by film.title;
end //

delimiter ;

call listar_peliculas_disponibles_tienda(1);


# 7. Reporte de ingresos por tienda
