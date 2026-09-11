--subquery challenge 
use sampledb
go

/*
	Return the following product details for the cheapest
	product(s) in the oes.products table:
	- product_id
	- product_name
	- list_price
	- category_id
*/

select product_id, product_name, list_price, category_id
from oes.products
where list_price = (
					select MIN(list_price)
					from oes.products
					)

/*
	Use a correlated subquery to return the following product
	details for the cheapest product(s) in each product category
	as given by the category_id column:
	- product_id
	- product_name
	- list_price
	- category_id
*/

select p1.product_id, p1.product_name, p1.list_price, p1.category_id
from oes.products p1
where list_price = (
					select min(list_price)
					from oes.products  p2
					where p2.category_id = p1.category_id
					);

/*
	Return the same result as challenge 2 i.e. the cheapest
	product(s) in each product category except this time by
	using an inner join to a derived table.
*/

select p1.product_id, p1.product_name, p1.list_price, p1.category_id
from oes.products p1
inner join (select category_id, min(list_price) as min_list_price
from oes.products 
group by category_id
) p2
on p1.category_id = p2.category_id
and p1.list_price = p2.min_list_price
					

/*
	Return the same result as challenge 2 and 3 i.e. the
	cheapest product(s) in each product category except this
	time by using a common table expression.
*/

with category_product
as (
	select category_id, min(list_price) as min_list_price
	from oes.products 
	group by category_id
	)

select
	p.category_id,
	p.product_name,
	p.list_price,
	p.product_id
from oes.products p
inner join category_product p2 
on p.category_id = p2.category_id
and p.list_price = p2.min_list_price

/*
	Repeat challenge 4, except this time include the product
	category name as given in the oes.product_categories
	table.
*/

with category_product
as (
	select category_id, min(list_price) as min_list_price
	from oes.products 
	group by category_id
	)

select
	p.product_name,
	p.list_price,
	p.product_id,
	pc.category_id

from oes.products p
inner join oes.product_categories pc
on pc.category_id = p.category_id
inner join category_product p2 
on p.category_id = p2.category_id
and p.list_price = p2.min_list_price

/*
	Use the NOT IN operator to return all employees who have never been the
	salesperson for any customer order. Include the following columns from
	hcm.employees:
	- employee_id
	- first_name
	- last_name
*/

select employee_id, first_name, last_name
from hcm.employees
where employee_id not in (select employee_id
from oes.orders
where employee_id is not null)

/*
	Return the same result as challenge 6, except use
	WHERE NOT EXISTS
*/

select e.employee_id, e.first_name, e.last_name
from hcm.employees e
where not exists (
					select 1
					from oes.orders o 
					where o.employee_id = e.employee_id
				 );

/*
	Return unique customers who have ordered the 'PBX Smart Watch 4’.
	Include:
	- customer_id
	- first_name
	- last_name
	- email
*/

select c.customer_id, c.first_name, c.last_name, c.email
from oes.customers c
where c.customer_id in (
						select o.customer_id
						from oes.orders o
						join oes.order_items oe
						on oe.order_id = o.order_id
						join oes.products p
						on p.product_id = oe.product_id
						where p.product_name = 'PBX Smart Watch 4'
						);