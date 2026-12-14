new_user <- function(id, name, active) {
  structure(
    list(id = id, name = name, active = active),
    class = "user"
  )
}

sorted_keys <- function(record) {
  sort(names(record))
}

ada <- new_user(7L, "Ada", TRUE)
print(sorted_keys(ada))
