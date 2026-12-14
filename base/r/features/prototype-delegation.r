`$.proto` <- function(object, name) {
  value <- get(name, envir = object, inherits = TRUE)
  if (is.function(value)) {
    function(...) value(object, ...)
  } else {
    value
  }
}

make_proto <- function(parent = emptyenv(), ...) {
  environment <- list2env(list(...), parent = parent)
  class(environment) <- "proto"
  environment
}

vehicle <- make_proto(
  wheels = 4L,
  describe = function(self) paste(self$wheels, "wheels")
)

bike <- make_proto(parent = vehicle, wheels = 2L)

cat(bike$describe(), "\n")
cat(vehicle$describe(), "\n")
