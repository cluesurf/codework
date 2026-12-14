label_expr <- function(x) {
  expression_text <- paste(deparse(substitute(x)), collapse = " ")
  value <- x
  sprintf("%s = %s", expression_text, value)
}

print(label_expr(2 + 3))
print(label_expr(4 * 5))
