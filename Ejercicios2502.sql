#Modifica lo necesario en las tablas para que se pueda tener un stock de unidades de cada película que se tiene en el inventario de los establecimientos.
alter table inventory
add column stock int not null default 1;

#Escribe las sentencias SQL necesarias para que la cliente Barbara Jones alquile una unidad de la película "Airplane Sierra" del establecimiento del distrito de Alberta. 
select customer_id, store_id from customer
where first_name = "Barbara" and last_name = "Jones";

select inventory.inventory_id, store.store_id from inventory
inner join film on inventory.film_id = film.film_id
inner join store on inventory.store_id = store.store_id
inner join address on store.address_id = address.address_id
left join rental on rental.inventory_id = inventory.inventory_id and rental.return_date is null
where film.title


delete from inventory;
insert into inventory (film_id, store_id, last_update)
select film.film_id, store.store_id, now() from film 
cross join store 
cross join (
    select 1 as n union all
    select 2 union all
    select 3 union all
    select 4 union all
    select 5
) as copies;


DELETE r
FROM rental r
JOIN inventory i ON r.inventory_id = i.inventory_id
JOIN film f ON i.film_id = f.film_id
WHERE f.title = 'AIRPLANE SIERRA';

DELETE i
FROM inventory i
JOIN film f ON i.film_id = f.film_id
WHERE f.title = 'AIRPLANE SIERRA';

DELETE FROM film
WHERE title = 'AIRPLANE SIERRA';
