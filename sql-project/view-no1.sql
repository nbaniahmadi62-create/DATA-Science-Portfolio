/* provide a view that combines details 
from orders,products,customers,and employees */
--use SalesDB
--drop view v_order_details
create view sales.v_order_details as(
select 
	o.OrderID,
	o.OrderDate,
	p.ProductID, -- foreign key to product table
	p.Product,
	p.Category,
	c.CustomerID, --foreign key to customer table
	coalesce(c.FirstName,' ' ) +' '+ coalesce(c.LastName, ' ') Customer_Name,
	c.Country,
	e.EmployeeID,
	coalesce(e.FirstName,' ' ) +' '+ coalesce(e.LastName, ' ') Employee_Name,
	o.SalesPersonID , -- foreign key to employee table
	o.Quantity,
	o.Sales
from sales.Orders o
left join Sales.Products p
on o.ProductID = p.ProductID
left join Sales.Customers c
on o.CustomerID = c.CustomerID
left join Sales.Employees e
on o.SalesPersonID = e.EmployeeID
)

/* provide a view for EU sales Team 
That combines details from all tables 
and excludesdata related to the USA */
--use SalesDB 
 select *
 from sales.v_order_details v_o
 where v_o.Country != 'USA'