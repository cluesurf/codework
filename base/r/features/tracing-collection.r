make_node <- function(value, next_node = NULL) {
  node <- new.env(parent = emptyenv())
  node$value <- value
  node$next_node <- next_node
  node
}

reclaimed <- character(0)
head <- make_node("head", make_node("middle", make_node("tail")))

orphan_a <- make_node("a")
orphan_b <- make_node("b", orphan_a)
orphan_a$next_node <- orphan_b

reg.finalizer(orphan_a, function(environment) reclaimed <<- c(reclaimed, "a"))
reg.finalizer(orphan_b, function(environment) reclaimed <<- c(reclaimed, "b"))

orphan_a <- NULL
orphan_b <- NULL
invisible(gc(full = TRUE))

print(head$next_node$next_node$value)
print(sort(reclaimed))
