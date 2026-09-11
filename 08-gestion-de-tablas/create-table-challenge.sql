--Create table challenge 

/*
	Create a table called dept in the dbo schema. Specify the following
	columns:
	- dept_id INT
	- dept_name VARCHAR(50)
	Give the IDENTITY property to the dept_id column. Also, put a
	primary key constraint on the dept_id column. Put a NOT NULL
	constraint on the dept_name column.
*/
drop table dbo.emp
create table dbo.dept (
						dept_id int identity (1,1),
						dept_name varchar (50) not null,
						constraint pk_dept_dept_id primary key (dept_id)
						);
						
/*
	Write an insert statement to insert the following row into the
	dbo.dept table:
*/

insert into dbo.dept (dept_name)
	values ('Business Intelligence');


/*
	Populate the dbo.dept table with more rows: Insert all
	department names from the hcm.departments table.
*/
select * from dbo.dept
select * from hcm.departments

insert into dbo.dept (dept_name)
select department_name
from hcm.departments

/*
	Create a table called emp in the dbo schema. Specify the following columns:
	- emp_id INT
	- first_name VARCHAR(50)
	- last_name VARCHAR(50)
	- hire_date DATE
	- dept_id INT
	Give the IDENTITY property to the emp_id column. Also, put a primary key
	constraint on the emp_id column. Put NOT NULL constraints on any columns you
	think need them. Put a foreign key constraint on the dept_id column which
	references back to the dept_id column from the dbo.dept table.
*/

create table dbo.emp (
						emp_id int identity (1,1),
						first_name varchar (50) not null,
						last_name varchar (50),
						hire_date date,
						dept_id int not null,
						constraint pk_emp_emp_if primary key (emp_id),
						constraint fk_emp_dept foreign key (dept_id) references dbo.dept(dept_id)
						);

/*
	Populate the dbo.emp table with the following two employees:
*/

select * from dbo.emp

insert into dbo.emp(first_name, last_name, hire_date, dept_id)
	values ('Scott', 'Davis', '20201211', '1'),
			('Mirian', 'Yardley', '20201205', '1');