SELECT 
 customerid,
 SUM(Sales) sumscore,
 rank() over(ORDER BY SUM(Sales)) [Rank sum]
from Sales.Orders
GROUP BY CustomerID

select *
from sales.Orders

--Rank(unique rank)the orders based on their sales from highest to lowest
--Row|_Number() shared Ranking , leaving gaps (skipping)
--and dosnt handles ties
--dense_Rank() shared Ranking , leaving no gaps (no skipping)
select 
    OrderID,
    ProductID,
    sales,
    RANK()       OVER(ORDER BY sales DESC)rank_on_sales,
    ROW_NUMBER() OVER(ORDER BY sales  DESC) row_number_on_sales,
    DENSE_RANK() over (ORDER BY sales DESC) Dense_rank_on_sales
FROM Sales.Orders

---find the top 5 highest sales for each product 
SELECT 
productID,
sales,
ROW_NUMBER() over(partition by productID ORDER BY sales DESC) tophigh_rownumber
FROM sales.Orders
---fined top of each product 
select *
from (
       SELECT 
            productID,
            sales,
            ROW_NUMBER() over(partition by productID ORDER BY sales DESC) tophigh_rownumber
        FROM sales.Orders

)t 
where tophigh_rownumber = 1

--find lowest 2 customers based on their total sales
select *
from(
select 
--ProductID,
--Sales,
CustomerID,
SUM(sales) sum_sales,
ROW_NUMBER() over (ORDER BY SUM(sales)) row_low
FROM Sales.Orders
GROUP BY CustomerID
)t 
where row_low <= 2

--use case : assign unique IDs to the rows of the 'order Archive ' table
 select 
 ROW_NUMBER()over (ORDER BY orderid,orderdate) uniqueID,
 *
 from sales.OrdersArchive

 --identify duplicatee rows of the 'order Archive ' table and return clean result
 