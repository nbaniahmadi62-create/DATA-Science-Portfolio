-- create / Alter procedure by Variable 
--======================================
--tootal customer from Germany /special country 
-- Average Score frome Germany /special country



create PROCEDURE TotalAvgScourErrHandling @COUNTRY varchar(50) ='USA'
AS
BEGIN      -- After the first BEGIN set  BEGIN TRY until befor last END .
BEGIN TRY 

		--============== Declare Variables ===================
		DECLARE @Totalcustomer INT , @Avgscore  FLOAT
 
		 --====================CONTROL FLOW ===================
		-- Prepare & Cleanup Data

		IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country= @COUNTRY)
		BEGIN
		  UPDATE Sales.Customers
			SET Score = 0
			WHERE Score IS NULL AND Country = @COUNTRY
			PRINT 'UPDATING COMPLETED'
		END 

		ELSE
		BEGIN 
			PRINT 'NO NULL FOUNDED! DATA IS CLEAN' 
		END;
		--GENERATING REPORT
			select 
			@Totalcustomer = count(CustomerID)  ,
			@Avgscore = avg(score) 
			from Sales.Customers 
			where Country = @COUNTRY
			group by Country,CustomerID; 

			print 'Total Customers from ' + @COUNTRY + ':' + cast(@Totalcustomer AS NVARCHAR);
			print 'Avrage Score from ' + @COUNTRY + ':' + cast(@Avgscore AS NVARCHAR);

		-- find the total number of order and total sales for specific country 
			select 
			COUNT(OrderID) countcustom,
			SUM(sales) totalsale ,
			1/0
			from Sales.Orders o
			left join Sales.Customers c 
			on o.CustomerID = c.CustomerID
			where c.Country = @country ;
--BEFOR LAST END SET END TRY and set catch belok
END TRY

BEGIN CATCH
   PRINT('An Error occured.');
   PRINT(' Error Message :'+ Error_Message());
   PRINT(' Error Number :'+ cast(Error_Number() AS NVARCHAR));
   PRINT(' Error lINE :'+ cast(Error_Line() AS NVARCHAR));
   PRINT(' Error Procedure :'+ cast(Error_procedure() AS NVARCHAR));
END CATCH

END 
GO

EXEC TotalAvgScourErrHandling
EXEC TotalAvgScourErrHandling @COUNTRY='USA'
SELECT * 
FROM Sales.Customers