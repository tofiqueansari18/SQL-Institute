use customers_database;
select * from customers;

select *
from customers
where first_name like "j%";

select *
from customers
where first_name like "%a";

select *
from customers
where first_name like "%a%";

select *
from customers
where address like "%65%";

select *
from customers
where first_name like "k_____";

select *
from customers
where first_name like "k____i";

select *
from customers
where phone like "91%";

select count(*)
from customers
where address like "%road%" or address like "%circle%";

select *
from customers
where address regexp "65";

select *
from customers
where address regexp "^65";

select *
from customers
where address regexp "Marg$";

select *
from customers
where address regexp "circle|road|Marg$";

select *
from customers
order by points desc;

select * 
from customers
order by first_name asc, last_name desc;

select * 
from customers
order by first_name asc, last_name asc;

select * 
from customers
order by points desc
limit 1
;

select * 
from customers
where sector = "IT"
order by points desc
limit 5
;

select * 
from customers
where sector = "IT"
order by points desc
limit 1 offset 1
;