USE SAMPLEDB
GO

/*
	Select countries from the hcm.countries table which
	start with the letter ‘N’.
*/

SELECT *
FROM hcm.countries
WHERE country_name like 'N%'

/*
	Select customers from the oes.customers table who
	have a Gmail email address.
*/

SELECT customer_id, first_name, last_name, email
FROM oes.customers
WHERE email like '%Gmail%'

/*
	Select product names from the oes.products table
	which contain the word ‘mouse’ anywhere within the
	product name.
*/

SELECT product_name
FROM oes.products
WHERE product_name like '%mouse%'

/*
	Select all product names from the oes.products table
	which end in a number.
*/

SELECT product_name
FROM oes.products
WHERE product_name like '%[0-9]'

