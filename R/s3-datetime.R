# as.DateTime

#Jul 28 1988
datetime1 <-  strptime(x= "Jul 28 1988",format = "%b %d %Y")
print (datetime1)

 # 2011-11-15
datetime2 <-  strptime(x="2011-11-15" , format = "%Y-%m-%d")
print(datetime2)

# 11/September/2001
 datetime3 <-  strptime(x="11/September/2001" , format = "%d/%B/%Y")
 print (datetime3)
 