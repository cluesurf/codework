nickname <- NULL

display_name <- function(name) {
  if (is.null(name)) "guest" else name
}

c(display_name(nickname), display_name(""), display_name("Ada"))
