library(promises)
library(coro)

resolve_name <- function(name) {
  promise_resolve(name)
}

fetch_greeting <- async(function(name) {
  resolved <- await(resolve_name(name))
  paste0("Hello, ", resolved, "!")
})

greeting_promise <- fetch_greeting("Ada")
then(greeting_promise, function(message) print(message))
later::run_now()
