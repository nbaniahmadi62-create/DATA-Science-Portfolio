select *
from Sales.Customers

select *
from Sales.Orders
--========================
--step 1 : creat procedure 
--========================
CREATE PROCEDURE totalsalescountry  AS
BEGIN 
--==================================================
--step2 :  Turning the query into a stored procedure
--==================================================
/* find the total salery for each customer from usa    */ 
   SELECT 
   c.Country,
   o.CustomerID,
   SUM(Sales)  TOTALSALE
   FROM Sales.Orders o
   join sales.Customers c
   on o.CustomerID = c.CustomerID
   where c.Country  = 'usa'
   group by c.Country , o.CustomerID 
END
--=============================
--step3 : EXECUTE the procedure 
--=============================
EXEC totalsalescountry