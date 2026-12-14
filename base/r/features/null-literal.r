display_name <- function(nickname) {
  if (is.null(nickname)) {
    return("guest")
  }
  nickname
}

nickname <- NULL
print(display_name(nickname))
print(display_name("Ada"))
print(display_name(""))
