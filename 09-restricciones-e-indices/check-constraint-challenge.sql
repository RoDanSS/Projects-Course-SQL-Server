select * from bird.antarctic_populations

alter table hcm.employees
add constraint chk_employees_salary check (salary >= 0)


select 
	COUNT (distinct (locality)) as cardinality
from bird.antarctic_populations

select 
	(COUNT (distinct (locality)) * 1.0 /  COUNT(*)) as avg_selectivity
from bird.antarctic_populations

select
	(select COUNT (*) from bird.antarctic_populations where locality = 'Anvers Island') * 1.0 / COUNT(*) as selecttivity_for_value_Anvers
from bird.antarctic_populations