library(glue)

format_status <- function(name, unread_count) {
  glue("Hello, {name} ({unread_count} unread)")
}

print(format_status("Ada", 3L))
