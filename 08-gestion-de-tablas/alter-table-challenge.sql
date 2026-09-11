--Alter Table Challenge 

/*
Challenge:
	Add a new column called ‘termination_date’ onto the
	hcm.employees table. Give this new column a data type of
	DATE.
	Hint:
	Use an ALTER TABLE…ADD… statement.
*/

ALTER TABLE hcm.employees
ADD termination_date DATE;


select * from hcm.employees

/*
	Challenge:
	Write two SQL statements to change the data type of the
	first_name and last_name columns to NVARCHAR(60) in the
	oes.customers table.
	Hint:
	Use two ALTER TABLE…ALTER COLUMN… statements.
	One for each column.
*/
ALTER TABLE oes.customers
alter column first_name NVARCHAR(60) NOT NULL;
ALTER TABLE oes.customers
alter column last_name NVARCHAR(60) NOT NULL;

select * from oes.customers

/*
	Challenge:
	Use sp_rename to rename the column name 'phone' to
	'main_phone' in the oes.customers table. Note that this
	challenge does not use an ALTER TABLE statement.
	Hint:
	sp_rename 'schema_name.table_name.old_column_name', 'new_column_name', 'COLUMN';
*/

SP_RENAME 'oes.customers.phone', 'main_phone', 'COLUMN'