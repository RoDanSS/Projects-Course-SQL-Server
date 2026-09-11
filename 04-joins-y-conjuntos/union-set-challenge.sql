-- Set challenge
use SAMPLEDB
go 

/*
	Return all rows from both the bird.california_sightings
	table and the bird.arizona_sightings table. Use column
	names from the bird.california_sightings table.
*/

select *
from bird.arizona_sightings
union all
select *
from bird.california_sightings

/*
	Return all rows from both the bird.california_sightings
	table and the bird.arizona_sightings table. Use column
	names from the bird.california_sightings table.
*/

select scientific_name
from bird.arizona_sightings
union
select scientific_name
from bird.california_sightings

/*
	Return all unique combinations of species
	(scientific_name) and state name. The state_name will
	need to be added on as a new expression which gives
	the applicable state name. Use column names from the
	bird.california_sightings table. Order by state_name
	and then by scientific_name in ascending order.
*/

select scientific_name, 'California' as state_name
from bird.california_sightings
union 
select scientific_name, 'Arizona'
from bird.arizona_sightings
order by state_name, scientific_name

/*
	Return all rows from all the bird sightings tables i.e.
	Arizona, California and Florida. Use column names from
	the bird.california_sightings table.
*/

select sighting_id, common_name, scientific_name, location_of_sighting, sighting_date, 'California' as state_name
from bird.california_sightings
union all
select sighting_id, common_name, scientific_name, sighting_location, sighting_date, 'Arizona'
from bird.arizona_sightings
Union all
select observation_id, null common_name, scientific_name, locality, sighting_datetime, 'Florida'
from bird.florida_sightings

/*
	Return all unique customer ids for customers who havem placed orders.
*/

select customer_id
from oes.customers
intersect
select  customer_id
from oes.orders

/*
	Return all unique product ids for products that are	currently not in stock.
*/

select product_id
from oes.products
except
select product_id
from oes.inventories