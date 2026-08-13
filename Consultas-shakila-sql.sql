-- 2. Películas con clasificación R
select title
from film
where rating = 'R';

--3. Actores con actor_id entre 30 y 40
select first_name, last_name
from actor a 
where actor_id between 30 and 40;

--4. Películas cuyo idioma coincide con el idioma original 
select title 
from film 
where original_language_id is not null
and language_id = original_language_id;

--5. Ordena las películas ordenadas por duración ascendete 
select title, length 
from film 
order by length asc;

--6. Actores con 'Allen' en su apellido 
select first_name , last_name
from actor 
where last_name ='ALLEN';

--7. Cantidad total de películas por clasificación
select rating, count (*)
from film 
group by rating;

--8. Películas PG-13 o con duración mayor a 3 horas (180 minutos)
select title 
from film 
where rating = 'PG-13' or length > 180;

--9. Varianza  o variabilidad del coste de reemplazo 
select variance (replacement_cost)
from film;

--10. Mayor y menor duración de una película
select max(length) as mayor_duración, min(length) as menor_duración
from film;

--11. Coste del antepenúltimo alquiler ordenado por fecha 
select p.amount
from payment p 
join rental r on p.rental_id = r.rental_id 
order by r.rental_date desc
limit 1 offset 2; 

--12. Título de las películas cuya clasificación  no sea NC-17 ni G
select title 
from film
where rating != 'NC-17' and rating != 'G';

--13. Promedio de duración agrupado por la clasificación 
select rating, avg (length) as promedio_duracion 
from film 
group by rating;

--14. Títulos de las películas con duración mayor a 180 minutos
select title 
from film 
where length > 180;

--15. Dinero total generado en pagos 
select sum(amount) as total_generado
from payment;

--16. Los 10 clientes con mayor ID 
select customer_id, first_name, last_name 
from customer 
order by customer_id desc
limit 10;

--17. Actores  que aparecen en la película 'Egg Igby'
select a.first_name, a.last_name
from actor a
join film_actor  fa on a.actor_id = fa.actor_id 
join film f on fa.film_id = f.film_id 
where f.title = 'EGG IGBY';

--18. Nombres de las películas únicos
select distinct title 
from film;

--19. Comedias con duración mayor a 180 minutos
select f.title
from film f 
join film_category fc on f.film_id = fc .film_id 
join category c on fc.category_id = c.category_id 
where c.name = 'Comedy' and f.length > 180;

--20. Categorías promedio de duración mayor a 110 minutos 
select c.name, avg (f.length) as promedio_duracion
from category c
join film_category fc on c.category_id = fc.category_id 
join film f on fc.film_id = f.film_id 
group by c.name 
having avg(f.length) > 110;

--21. Media de duración del alquiler de las películas 
select  avg(rental_duration) as media_dias_aquiler 
from film;

--22. Nombre y apellidos de todos los actores y actrices 
select concat(first_name, ' ', last_name) as nombre_completo 
from actor;

--23. Número de alquiler por día, ordenado de forma descendente
select date(rental_date) as dia, count(*) as total_alquileres 
from rental 
group by date (rental_date)
order by  total_alquileres desc;

--24. Películas con duración superior al promedio
select title, length
from film 
where length > (
select avg(length)
from film);

--25. Número de alquileres registrados por mes 
select date(rental_date) as fecha_alquiler, count(*) as total_alquileres
from rental
group by date (rental_date)
order by fecha_alquiler;

--26 Promedio, desviación estándar y varianza del total pagado 
select avg(amount) as promedio,
  stddev(amount) as desviacion_estandar,
  variance(amount) as varianza 
from payment;

--27. Películas que se alquilan por encima del precio medio 
select title, rental_rate
from film 
where rental_rate >(
select avg (rental_rate)
from film);

--28. Actores con más de 40 películas 
select actor_id 
from film_actor 
group by actor_id 
having count (film_id) > 40;

--29. Películas y su cantidad disponible en el inventario
select f.title, count(i.inventory_id) as cantidad_disponible
from film f
left join inventory i on f.film_id = i.film_id 
group by f.film_id , f.title;

--30 Actores y el número de películas en las que ha actuado.
select a.first_name, a.last_name, count (fa.film_id) as total_peliculas
from actor a
join film_actor fa on a.actor_id = fa.actor_id
group by a.actor_id, a.first_name, a.last_name;

--31. Todas las películas y sus actores (incluso si no tienen)
select f.title, a.first_name, a.last_name
from film f
left join film_actor fa on f.film_id = fa.film_id
left join actor a on fa.actor_id = a.actor_id;

--32. Todos los actores y sus películas (incluso si no han actuado en ninguna)
select a.first_name, a.last_name, f.title
from actor a
left join film_actor fa on a.actor_id = fa.actor_id
left join film f on  fa.film_id = f.film_id;

--33. Películas y todos los registros de alquiler asociados
select f.title, r.rental_id, r.rental_date
from film f
left join inventory i on f.film_id = i.film_id
left join rental r on i.inventory_id = r.inventory_id;

--34. Los 5 clientes que más dinero han gastado
select c.customer_id, c.first_name, c.last_name, sum(p.amount) as total_gastado
from customer c
join payment p on c.customer_id = p.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_gastado desc
limit 5;

--35. Actores cuyo primer nombre es 'Johnny'
select first_name, last_name
from actor
where first_name = 'JOHNNY';

--36. Renombrar first_name como Nombre y last_name como Apellido
select first_name as Nombre, last_name as  Apellido
from actor;

--37. ID del actor más bajo y más alto
select min(actor_id) as id_minimo, max(actor_id) as id_maximo
from actor;

--38. Número total de actores
select count(*) as total_actores
from actor;

--39. Actores ordenados por apellido ascendente
select first_name, last_name
from actor
order by last_name asc;

--40. Primeras 5 películas
SELECT *
FROM film
LIMIT 5;

--41. Actores agrupados por nombre y conteo de repeticiones
select first_name, count(*) as total_con_mismo_nombre
from actor
group by first_name
order by total_con_mismo_nombre desc;

--42. Alquileres y nombres de los clientes
select r.rental_id, r.rental_date, c.first_name, c.last_name
from rental r
join customer c on r.customer_id = c.customer_id;

--43. Todos los clientes y sus alquileres (incluso sin alquileres)
select c.customer_id, c.first_name, c.last_name, r.rental_id, r.rental_date
from customer c
left join rental r on c.customer_id = r.customer_id;

--44. Cross Join entre film y category
select f.title, c.name
from film f
cross join category c;

--45. Actores en películas de la categoría 'Action'
select distinct a.first_name, a.last_name
from actor a
join film_actor fa on a.actor_id = fa.actor_id
join film_category fc on fa.film_id = fc.film_id
join category c on  fc.category_id = c.category_id
where  c.name = 'Action';

--46. Actores que no han participado en ninguna película
select a.actor_id, a.first_name, a.last_name
from actor a
left join film_actor fa on a.actor_id = fa.actor_id
where fa.film_id is null;

--47. Actores y número de películas en las que participan
select a.first_name, a.last_name, count(fa.film_id) as total_peliculas
from actor a
join film_actor fa on a.actor_id = fa.actor_id
group by  a.actor_id, a.first_name, a.last_name;

--48. Crear vista actor_num_peliculas
create view actor_num_peliculas as
select a.first_name, a.last_name, count(fa.film_id) as total_peliculas
from actor a
join film_actor fa on  a.actor_id = fa.actor_id
group by a.actor_id, a.first_name, a.last_name;

--49. Total de alquileres por cliente
select c.customer_id, c.first_name, c.last_name, count(r.rental_id) as total_alquileres
from customer c
join rental r on c.customer_id = r.customer_id
group by  c.customer_id, c.first_name, c.last_name;

--50. Duración total de las películas de acción
select sum(f.length) as duracion_total_accion
from film f
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name = 'Action';

--51. Tabla temporal de alquileres por cliente
select c.customer_id, c.first_name, c.last_name, count(r.rental_id) as total_alquileres
from customer c
join rental r on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name;

-- 52. Tabla temporal de películas alquiladas al menos 10 veces
select f.film_id, f.title, count(r.rental_id) as total_veces_alquilada
from film f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by f.film_id, f.title
having count(r.rental_id) >= 10;

--53. Películas no devueltas por Tammy Sanders
select f.title
from customer c
join rental r on c.customer_id = r.customer_id
join inventory i on r.inventory_id = i.inventory_id
join film f on i.film_id = f.film_id
where c.first_name = 'TAMMY' 
  and c.last_name = 'SANDERS' 
  and r.return_date is null
order by f.title asc;

--54. Actores en películas de la categoría 'Sci-Fi' ordenados por apellido
select distinct a.first_name, a.last_name
from actor a
join film_actor fa on a.actor_id = fa.actor_id
join film_category fc on fa.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name = 'Sci-Fi'
order by a.last_name asc;

--55. actores en peliculas alquiladas despues del primer alquiler de 'Spartacus Cheaper'
select distinct a.first_name, a.last_name
from actor a
join film_actor fa on a.actor_id = fa.actor_id
join inventory i on fa.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
where r.rental_date > (
    select r2.rental_date
    from rental r2
    join inventory i2 on r2.inventory_id = i2.inventory_id
    join film f2 on i2.film_id = f2.film_id
    where f2.title = 'SPARTACUS CHEAPER'
    order by r2.rental_date asc
    limit 1
)
order by a.last_name asc;

--56. Actores que no han actuado en películas de la categoría 'Music'
select distinct a.first_name, a.last_name
from actor a
left join film_actor fa on a.actor_id = fa.actor_id
left join film_category fc on fa.film_id = fc.film_id
left join category c on fc.category_id = c.category_id and c.name = 'Music'
where c.category_id is null
order by a.last_name asc;

--57. Título de todas las películas que fueron alquiladas por más de 8 días
select distinct f.title
from film f
join inventory i on f.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
where (r.return_date - r.rental_date) > '8 days';

--58. Películas de la misma categoría que 'Animation'
select f.title
from film f
join film_category fc on f.film_id = fc.film_id
join category c on fc.category_id = c.category_id
where c.name = 'Animation';

--59. Películas con la misma duración que 'Dancing Fever' ordenadas alfabéticamente
select f.title
from film f
where f.length = (
    select length
    from film
    where title = 'DANCING FEVER'
)
order by f.title asc;

--60. clientes con al menos 7 peliculas distintas ordenados por apellido
select c.first_name, c.last_name
from customer c
join rental r on c.customer_id = r.customer_id
join inventory i on r.inventory_id = i.inventory_id
group by c.customer_id, c.first_name, c.last_name
having count(distinct i.film_id) >= 7
order by c.last_name asc;

--61. Total de alquileres agrupados por categoría
select c.name as category_name, count(r.rental_id) as total_alquileres
from category c
join film_category fc on c.category_id = fc.category_id
join inventory i on fc.film_id = i.film_id
join rental r on i.inventory_id = r.inventory_id
group by c.name
order by total_alquileres desc;

--62. Películas estrenadas en 2006 agrupadas por categoría
select c.name as category_name, count(f.film_id) as total_peliculas
from category c
join film_category fc on c.category_id = fc.category_id
join film f on fc.film_id = f.film_id
where f.release_year = 2006
group by c.name
order by total_peliculas desc;

--63. Combinación de cada empleado con cada tienda (cross join)
select s.first_name, s.last_name, st.store_id
from staff s
cross join store st;

--64. Total de alquileres por cliente con ID, nombre y apellido
select c.customer_id, c.first_name, c.last_name, count(r.rental_id) as total_alquileres
from customer c
left join rental r on c.customer_id = r.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_alquileres desc;