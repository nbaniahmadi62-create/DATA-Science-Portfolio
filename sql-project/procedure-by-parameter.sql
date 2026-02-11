--use SalesDB

select * 
from Sales.Customers
 select * 
from  Sales.Orders
GO 


--creat proceduere by parameter 
create PROCEDURE  Getcustomsummery @country nvarchar(50)= 'USA' 
As
BEGIN


	-- find the total number of order and total sales for specific country 
	select 
	COUNT(OrderID) countcustom,
	SUM(sales) totalsale 
	from Sales.Orders o
	left join Sales.Customers c 
	on o.CustomerID = c.CustomerID
	where c.Country = @country
END

EXEC Getcustomsummery @country = 'GERMANY'