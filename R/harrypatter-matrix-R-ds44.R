hp_matrix <- matrix(c(490.988,314.14,290.475,247.9,309.306,165.8),nrow = 3,ncol = 2)


rownames(hp_matrix) <- c("HP1","HP2","HP3")
colnames(hp_matrix) <- c("US","NUS")
hp_matrix
x <-  nrow(hp_matrix)
x
hp_rowsum <-  matrix(data = 1:x,nrow = x , ncol= 1)
hp_rowsum <- rowSums(hp_matrix)
cbind(hp_matrix , hp_rowsum)

y <- ncol(cbind(hp_matrix , hp_rowsum))
y
hp_colsum <-  matrix(data = 1:y,nrow = 1 , ncol= y)
hp_colsum <-  colSums(cbind(hp_matrix , hp_rowsum))
rbind(cbind(hp_matrix , hp_rowsum), hp_colsum)
