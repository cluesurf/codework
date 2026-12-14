evaluate_source <- function(source_text) {
  eval(parse(text = source_text), envir = baseenv())
}

print(evaluate_source("6 * 7"))
print(evaluate_source("10 + 5 * 2"))
