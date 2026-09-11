/*se a SELECT statement to get the first_name and last_name of all employees.*/

SELECT first_name, last_name
FROM hcm.employees

/*Use a SELECT statement to get the last_name and city of all 
customers. Alias the last_name to customer_last_name in the
query.
*/
SELECT last_name as customer_last_name, city
from oes.customers

/*Use a SELECT statement to select all columns from the oes.order_items table*/

SELECT *
from oes.order_items