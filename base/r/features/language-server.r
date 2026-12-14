# Start the official R Language Server Protocol server (CRAN: languageserver):
#   R --slave -e "languageserver::run()"
# Hovering over greet reports its signature and resolves go-to-definition.

greet <- function(name) {
  paste0("Hello, ", name, "!")
}

print(greet("Ada"))
