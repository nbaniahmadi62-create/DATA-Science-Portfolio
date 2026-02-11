#movie
name_movie <- c("The Shining")
cast_movie <- c("Jack Nicolson","shelly Duvall","Danny Lloyd")
review_movie <-  data.frame(
  "sourcr"= rep(c("IMDB"),each=3),
  "Score" = c(4, 5, 4.5),
  "Comment" = c("Brilliant","Horror Movie", "Masterpiece")
  
)

movie_lst <- list(name_movie,cast_movie,review_movie)
names(movie_lst) <-  c( c("Name","Cast","Review"))
movie_lst
selectname <-  movie_lst$Cast[2]
selectname
 movie_lst["info"] <-  c("year : 1980")
 movie_lst
 