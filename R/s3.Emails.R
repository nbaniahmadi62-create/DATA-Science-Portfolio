emails <- c("javad.rasooli@bpmn.edu", 
            "education@world.gov", 
            "babak.pirooz@peace.org",
            "@ invalid.edu", 
            "sadeghi@apbarez.edu", 
            "hassaneskandari@codeman.ir") 
#------ a-----------
correctemail <-  emails[grep(pattern = "^@", x=emails)]
print (correctemail)
#-------b-----------
callemail <-  emails[grep(pattern = ".+@.+\\.[A-Za-z]{2,}$", x=emails)]
print(callemail)
#-------c-----------

changemail <- sub(pattern = "@.*", replacement ="@jsharif" , x=callemail )
print(changemail)