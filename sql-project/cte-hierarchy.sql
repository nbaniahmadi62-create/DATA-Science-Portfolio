/* show the employee hierarchy by 
displaying each employee's level within the organization.  */

--use SalesDB
WITH cte_hierarchy AS
(
-- anchor query
   select 
      ManagerID,
      firstname,
      lastname,
      employeeid,
      1 as level 
    from Sales.Employees
    WHERE ManagerID is NULL
UNION ALL
 -- Recursivee CTE
  select 
      se.ManagerID,
      se.FirstName,
      se.LastName,
      se.EmployeeID,
    level +1
  from Sales.Employees se
INNER join cte_hierarchy ch  
ON se.ManagerID = ch.EmployeeID

)
SELECT * 
from cte_hierarchy