#productio_lines_worker
Worker <- c("W","W2","W3","W4","W5")
#workrfact <- factor(x=Worker, 
 #      labels =c("Worker1","Worker2","Worker3","Worker4","Worker5" )
 #     )



Speed <-  c ("Ziad","Kam","Kam","Ziad","kheilyZiad")
speedfact <- factor(x =Speed,
       levels = c("Kam","Ziad","kheilyZiad") , 
       ordered = TRUE
)
Worker
speedfact
speedfact[2] > speedfact[5]
