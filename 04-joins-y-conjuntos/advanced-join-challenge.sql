--Advanced join challenge 

/*
	Write a query to return employee details for all employees as well
	as the first and last name of each employee's manager. Include
	the following columns:
	- employee_id
	- first_name
	- last_name
	- manager_first_name (alias for first_name)
	- manager_last_name (alias for last_name)
*/

select 
	e.employee_id,
	e.first_name,
	e.last_name,
	m.first_name as manager_first_name,
	m.last_name as manager_first_name
from hcm.employees e left join hcm.employees m
on m.manager_id = e.employee_id

/*
	Write a query to return all the products at each warehouse.
	Include the following attributes:
	- product_id
	- product_name
	- warehouse_id
	- warehouse_name
	- quantity_on_hand
*/

select 
p.product_id,
p.product_name,
w.warehouse_id,
w.warehouse_name,
i.quantity_on_hand
from oes.products p inner join oes.inventories i
on p.product_id = i.product_id
inner join oes.warehouses w 
on w.warehouse_id = i.warehouse_id

/*
	Write a query to return the following attributes for all
	employees from Australia:
	- employee_id
	- first_name
	- last_name
	- department_name
	- job_title
	- state_province
*/

select 
	e.employee_id,
	e.first_name,
	e.last_name,
	d.department_id,
	j.job_title,
	e.state_province,
	c.country_name
from hcm.employees e 
left join hcm.departments d
on e.department_id = d.department_id
inner join hcm.jobs j
on j.job_id = e.job_id
inner join hcm.countries c
on c.country_id = e.country_id
where c.country_name = 'Australia'

/*
	Return the total quantity ordered of each product in each
	category. Do not include products which have never been
	ordered. Include the product name and category name in the
	query. Order the results by category name from A to Z and
	then within each category name order by product name from
	A to Z.
*/

select
	p.product_name,
	pc.category_name,
	sum (oi.quantity) as total_quantity
from oes.products p 
join oes.product_categories pc
on p.category_id = pc.category_id
join oes.order_items oi 
on oi.product_id = p.product_id
group by pc.category_name, p.product_name
order by pc.category_name, p.product_name

/*
	Return the total quantity ordered of each product in each
	category. Include products which have never been ordered and
	give these a total quantity ordered of 0. Include the product name
	and category name in the query. Order the results by category
	name from A to Z and then within each category name order by
	product name from A to Z.
*/

select
	p.product_name,
	pc.category_name,
	sum (coalesce(oi.quantity, 0)) as total_quantity
from oes.products p 
left join oes.product_categories pc
on p.category_id = pc.category_id
join oes.order_items oi 
on oi.product_id = p.product_id
group by pc.category_name, p.product_name
order by pc.category_name, p.product_name

--or

select
	p.product_name,
	pc.category_name,
	coalesce(sum(oi.quantity), 0) as total_quantity
from oes.products p 
left join oes.product_categories pc
on p.category_id = pc.category_id
join oes.order_items oi 
on oi.product_id = p.product_id
group by pc.category_name, p.product_name
order by pc.category_name, p.product_name