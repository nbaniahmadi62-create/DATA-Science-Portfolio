
#Factor: Nominal
gender <-  c("M","F","M","F","M","M")
genderfact <- factor(x=gender,
       levels = c("M","F","u"),
       labels = c("Male","Female","Unisex"))
 
#Factor : Ordinal

temp <- c("VL","L","H","M","H","M")
tempfact <- factor(x= temp, levels =c("VL","L","M","H","VH") ,
       labels =c("veryLow","Low","Midum","High","VeryHigh" ),
       ordered = TRUE)
