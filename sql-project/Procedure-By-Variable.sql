-- create / Alter procedure by Variable 
--======================================
--tootal customer from Germany /special country 
-- Average Score frome Germany /special country



create PROCEDURE TotalAvgScour @COUNTRY varchar(50) ='USA'
AS
BEGIN
--============== Declare Variables ===================
DECLARE @Totalcustomer INT , @Avgscore  FLOAT

	select 
	@Totalcustomer = count(CustomerID)  ,
	@Avgscore = avg(score) 
	from Sales.Customers 
	where Country = @COUNTRY
	group by Country,CustomerID; 

	print 'Total Customers from ' + @COUNTRY + ':' + cast(@Totalcustomer AS NVARCHAR);
	print 'Avrage Score from ' + @COUNTRY + ':' + cast(@Avgscore AS NVARCHAR);

END

EXEC Getcustomsummery @country = 'germany'

EXEC TotalAvgScour @COUNTRY='Germany'