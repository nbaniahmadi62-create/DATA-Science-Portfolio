/* CTE Type :
    * NON recursive CTE : Stanaloan CTE , Nested CTE
    ** Recursive CTE 
*/
 --recursive CTE
 --use SalesDB
 /* Generate a sequence of numbers from 1 to 20 */
   WITH cte_recursive_sequence AS
  (
    select  -- anchor Query
    1 as number 
 UNION ALL
 
     SELECT  --recursive query 
    crs.number +1 
    from  cte_recursive_sequence crs
    WHERE crs.number <20  -- break condition 
  )
--main query 
select 
* 
FROM cte_recursive_sequence 
OPTION  (maxrecursion 222 ) -- set max recursive


