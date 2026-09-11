--Join Challenge

/*
	Write a query to return the following attributes for all
	employees, including employees who do not belong to a
	department:
	- employee_id
	- first_name
	- last_name
	- salary
	- department_name
*/

select e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
from hcm.employees e 
inner join hcm.departments d 
on  d.department_id = e.department_id

/*
	Write a query to return the following attributes for employees who
	belong to a department:
	- employee_id
	- first_name
	- last_name
	- salary
	- department_name
*/

select e.employee_id, e.first_name, e.last_name, e.salary, d.department_name
from hcm.employees e 
left outer join hcm.departments d 
on  d.department_id = e.department_id


/*
	Write a query to return the total number of employees in
	each department. Include the department_name in the
	query result. Also, include employees who have not been
	assigned to a department.
*/

select d.department_name, count(*) as employee_count
from hcm.employees e 
right outer join hcm.departments d 
on  d.department_id = e.department_id
group by d.department_name