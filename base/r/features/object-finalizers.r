cleanup_log <- character(0)

new_resource_handle <- function(label) {
  handle <- new.env(parent = emptyenv())
  handle$label <- label
  reg.finalizer(handle, function(environment) {
    cleanup_log <<- c(cleanup_log, "released")
  })
  handle
}

handle <- new_resource_handle("socket")
handle <- NULL
invisible(gc(full = TRUE))

print(cleanup_log)
