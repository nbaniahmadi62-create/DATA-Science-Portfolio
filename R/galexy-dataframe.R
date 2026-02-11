# table = data.frame
solarsystem <-  data.frame(
  "name"= c("mercury","venus","earth","mars","jupiter","saturn","uranus","neptune"),
  "type"= c(rep(c("terresterial","gas" ),each=4)),
  "diameter"= c(0.382,0.949,1,0.532,11.209,9.449,4.007,3.883),
  "rotation"=c(58.64,-243.02,1,1.03,0.41,0.43,-0.72,0.67),
  "hasring"= c(rep(c("False","True"),each=4))
    )
solarsystem
solarsystem$diameter
ordersolarsystem <-  solarsystem[order(solarsystem$diameter),]
ordersolarsystem

