label_expr <- function(x) {
  source_text <- paste(deparse(substitute(x)), collapse = "")
  paste(source_text, "=", x)
}

label_expr(2 + 3)
