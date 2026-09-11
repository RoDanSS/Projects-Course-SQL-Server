--Stored Procedure Challenges

/*
	Create a stored procedure called oes.getQuantityOnHand that
	returns the quantity_on_hand in the oes.inventories table for a
	given product_id and warehouse_id.
	Execute the stored procedure to return the quantity on hand of
	product id 4 at warehouse id 2.
*/

--select * from oes.inventories

CREATE PROCEDURE oes.getQuantityOnHand 
	(
	@product_id int,
	@warehouse_id int
	)
	as 
	begin
	select 
		product_id, 
		warehouse_id,
		quantity_on_hand
	from oes.inventories
	where product_id = @product_id and warehouse_id = @warehouse_id
	end
go 

exec oes.getQuantityOnHand 4, 2;


/*
	Create a stored procedure called oes.getCurrentProducts
	that returns current products (discontinued = 0) in the
	oes.products table. In addition, define two input parameters:
	- A parameter called @product_name of data type VARCHAR(100).
	Allow users to wildcard search on the product_name.
	- A parameter called @max_list_price of data type
	DECIMAL(19,4). Allow users to only include current products
	that have a list_price that is less than or equal to a
	specified value for this parameter.
	Execute the stored procedure to return current products that
	contain the word ‘Drone’ and have a maximum price of $700.
*/


create or alter procedure oes.getCurrentPorducts
	(
	@product_name varchar(100),
	@max_list_price decimal(19,4)
	)

	as 
	begin 
	select 
		product_id,
		product_name,
		category_id,
		list_price,
		discontinued
	from oes.products
	where discontinued = 0 
	and list_price <= @max_list_price
	and product_name like '%' + @product_name + '%'

	end 
go

exec oes.getCurrentPorducts 'Drone', 700
/*
	Create a stored procedure called oes.transferFunds that
	transfers money from one bank account to another bank
	account by updating the balance column in the
	oes.bank_accounts table. Also, insert the bank transaction
	details into oes.bank_transactions table. Define three input
	parameters:
	- @withdraw_account_id of data type INT
	- @deposit_account_id of data type INT
	- @transfer_amount of data type DECIMAL(30,2)
	Test the stored procedure by transferring $100 from Anna’s
	bank account to Bob’s account.
*/

create procedure oes.transferFunds 
	(
	@withdraw_account_id int,
	@deposit_account_id int,
	@transfer_amount decimal (30,2)
	)

	as 
	begin 
		select
			account_id,
			account_name,
			balance,

		from oes.bank_accounts b inner join oes.bank_transactions
	commit