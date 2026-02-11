/* CTE Type :
    * NON recursive CTE : Stanaloan CTE , Nested CTE
    ** Recursive CTE 
*/

 --use salesDB
 /* step #1: find the total sales per customer */
 WITH cte_total_sales  AS  -- Standalone CTE
(
 select 
  CustomerID,
  SUM(sales) as totalsale3
 FROM Sales.Orders 
 GROUP BY CustomerID
)
 /* multiple standloan custome 
step #2 find the last order date per custome .*/
, cte_last_order AS   --multiple Standalone CTE
(
   SELECT 
   customerID,
   max(OrderDate) as lastoredr
   FROM Sales.Orders
   GROUP BY CustomerID

)
/* nested custome 
step #3 Rank customer based on total sales per customer. */
, cte_rank_on_totalsale AS
(
SELECT CustomerID,
rank() over(order by totalsale3  desc) as rank_custom
from cte_total_sales cts
)
, cte_segment_on_totalsales AS  
(
    select   --nested CTE 
    customerID,
       
    CASE WHEN totalsale3 < 50 THEN 'low'
         WHEN totalsale3 < 85 THEN 'medium'
         WHEN totalsale3 < 100 THEN 'high'
         WHEN totalsale3 < 150 THEN 'very high'
         ELSE 'super '
     END segment_custom
from cte_total_sales  
)
select  -- Main Query
sc.FirstName,
sc.LastName,
sc.CustomerID,
cts.totalsale3,
clo.lastoredr,
crt.rank_custom,
segtotal.segment_custom
from Sales.Customers sc
left JOIN cte_total_sales  cts
on sc.CustomerID = cts.CustomerID
left join cte_last_order clo 
on sc.customerID = clo.CustomerID
left join cte_rank_on_totalsale crt 
on crt.CustomerID =  sc.CustomerID
 left join cte_segment_on_totalsales segtotal 
 on sc.CustomerID = segtotal.customerID
