create PROCEDURE TotalAvgTotalsalery @COUNTRY varchar(50) ='USA'
AS
BEGIN
--============== Declare Variables ===================
DECLARE @Totalcustomer INT , @Avgscore  FLOAT

--===================GENERATING REPORT =============== 
	select 
	@Totalcustomer = count(CustomerID)  ,
	@Avgscore = avg(score) 
	from Sales.Customers 
	where Country = @COUNTRY
	group by Country,CustomerID; 

	print 'Total Customers from ' + @COUNTRY + ':' + cast(@Totalcustomer AS NVARCHAR);
	print 'Avrage Score from ' + @COUNTRY + ':' + cast(@Avgscore AS NVARCHAR);

--find the total salery for each customer from usa
	 SELECT 
		   c.Country,
		   o.CustomerID,
		   SUM(Sales)  TOTALSALE
		
	FROM Sales.Orders o
	join sales.Customers c
	on o.CustomerID = c.CustomerID
	where c.Country  = 'usa'
	group by c.Country , o.CustomerID ;

END

	EXEC Getcustomsummery;
	EXEC TotalAvgTotalsalery @COUNTRY = 'USA';