run_with_trace <- function() {
  log <- list2env(list(events = character(0)))

  work <- function() {
    log$events <- c(log$events, "open")
    on.exit(log$events <- c(log$events, "close"), add = TRUE)
    log$events <- c(log$events, "work")
  }

  work()
  log$events
}

print(run_with_trace())
