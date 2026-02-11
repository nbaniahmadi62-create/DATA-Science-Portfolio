city <- c( "New York")
population <-  c ("8405837")
broughs  <-  c("Manhattan","Bronx","Brooklyn","Queens")
captal <- c("False")

NewYork_list <- list(city ,population,broughs,captal)

names(NewYork_list) <- c("city","population","broughs","captal")





   
    for(index in 1:length(NewYork_list)){
      print(names(NewYork_list[index]))
      print("----------")
       for ( rowreteration in 1:length(NewYork_list[[index]])){
          print (NewYork_list[[index]][rowreteration])
        }
        print("===========================")

    }

