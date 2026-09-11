--Funtional challenge

/*
	Concatenate the first name and last name of each employee.
	Include a single space between the first and last name. Name
	the new expression employee_name. Include:
	- employee_id
	- first_name
	- last_name
	- employee_name
*/

select employee_id,
	first_name,
	last_name,
	first_name + ' ' + last_name as employee_name
from hcm.employees

--or 

select 
	employee_id,
	first_name,
	last_name,
	CONCAT(first_name, ' ', last_name) as employees_name
from hcm.employees

/*
	Concatenate the first name, middle name, and last name of
	each employee. Include a single space between each of the
	names. Name the new expression employee_name. Include:
	- employee_id
	- first_name
	- last_name
	- employee_name
*/

select employee_id,
	first_name,
	last_name,
	first_name + ISNULL(' ' + middle_name, '') + last_name as employee_name
from hcm.employees

/*
	Extract the genus name from the scientific_name as given in
	the bird.antarctic_species table.
*/

select species_id,
	scientific_name,
	common_name,
	SUBSTRING (scientific_name, 1, 10) as genus_scientific_name
from bird.antarctic_species

--correction 

select 
	scientific_name,
	left (scientific_name, CHARINDEX(' ', scientific_name)-1) as genus_name
from bird.antarctic_species

/*
	Extract the species name from the scientific_name as given in
	the bird.antarctic_species table.
*/

select 
	scientific_name,
	substring (scientific_name, CHARINDEX(' ', scientific_name)+1, LEN (scientific_name)) as name_species
from bird.antarctic_species


/*
	Return the age in years for all employees. Name this expression
	as employee_age. Include:
	- employee_id
	- first_name
	- last_name
	- birth_date
	- employee_age
*/

select
	employee_id,
	first_name,
	last_name,
	birth_date,
	DATEDIFF (year, birth_date, CURRENT_TIMESTAMP) as employee_age
from hcm.employees

/*
	Assuming an estimated shipping date of 7 days after the
	order date, add a column expression called
	estimated_shipping_date for all unshipped orders. Include:
	- order_id
	- order_date
	- estimated_shipping_date
*/

select 
	order_id,
	order_date,
	dateadd(day, 7, order_date) as estimated_shipping_date
from oes.orders
WHERE shipped_date IS NULL;

/*
	Calculate the average number of days it takes each shipping
	company to ship an order. Call this expression
	avg_shipping_days. Include:
	- company_name
	- avg_shipping_days
*/

select 
	s.company_name,
	avg(DATEDIFF(day, o.order_date, o.shipped_date)) as avg_shipping_days
from oes.orders o inner join oes.shippers s
on o.shipper_id = s.shipper_id
GROUP BY s.company_name