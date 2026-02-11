#divided by 2 & 3
# x <- as.integer(readline( prompt = "Enter your number \n"))
#  cat(" ineger number :",x )
  x <- 14
  if (x %% 2 == 0) {
    if (x %% 3 == 0) {
      print("Divided by 2 and 3 !!!")
    } else {
      print("Divided by 2!")
    }
  } else if (x %% 3 == 0) {
    print("Divided by 3!")
  } else {
    print("Neither divisible by 2 nor 3!!")
  }
  
  