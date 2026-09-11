--Case Expression Challenge

/*
	Select the following columns from the oes.products table:
	• product_id
	• product_name
	• discontinued
	Include a CASE expression in the SELECT statement called
	discontinued_description. Give this expression the string ‘No’ when
	the discontinued column equals 0 and a string of ‘Yes’ when the
	discontinued column equals 1. In all other cases give the expression
	the string of ‘unknown’.
*/

select
	product_id,
	product_name,
	discontinued,
	case when discontinued = 0 then 'Yes' 
	when discontinued = 1 then 'No' 
	else 'unknown'
	end as description_name
from oes.products

/*
	Select the following columns from the oes.products table:
		• product_id
		• product_name
		• list_price
	• Include a CASE expression in the SELECT statement called price_grade. For this
	expression..
	• If list_price is less than 50 then give the string ‘Low’.
	• If list_price is greater than or equal to 50 and list_price is less than 250 then
	give the string ‘Medium’.
	• If list_price is greater than or equal to 250 then give the string ‘High’.
	• In all other cases, give the expression the string of ‘unknown’.
*/

select
	product_id,
	product_name,
	list_price,
	case 
	when list_price < 50 then 'Low' 
	when list_price >= 50 and list_price < 250 then'Medium' 
	when list_price >= 250 then 'High'
	else 'unknown'
	end as Price_grade
from oes.products

/*
	Select the following columns from the oes.orders table:
		• order_id
		• order_date
		• shipped_date
	• Include a CASE expression called shipping_status which determines the difference
	in days between the order_date and the shipped_date. When this difference is less
	than or equal to 7 then give the string value ‘Shipped within one week’.
	• If the difference is greater than 7 days, then give the string ‘Shipped over a week
	later’.
	• If shipped_date is null then give the string ‘Not yet shipped’.
*/

select 
	order_id,
	order_date,
	shipped_date,
	case 
	when DATEDIFF (DAY, order_date, shipped_date) <= 7 then 'Enviado en una semana'
	when DATEDIFF (DAY, order_date, shipped_date) > 7 then 'Enviado en mas de una semana'
	when shipped_date is null then 'Aun no enviado'
	end as shipped_status
from oes.orders

/*
	Repeat the third challenge to derive the shipping_status
	expression, but this time get the count of orders by the
	shipping_status expression.
*/

select
	s.shipped_status,
	count(*) as order_count_by_status
from (
	select 
		case 
		when DATEDIFF (DAY, order_date, shipped_date) <= 7 then 'Enviado en una semana'
		when DATEDIFF (DAY, order_date, shipped_date) > 7 then 'Enviado en mas de una semana'
		when shipped_date is null then 'Aun no enviado'
		end as shipped_status
	from oes.orders
	) s
group by s.shipped_status