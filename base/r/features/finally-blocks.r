run_with_cleanup <- function(should_fail, log) {
  tryCatch(
    {
      log$entries <- c(log$entries, "open")
      if (should_fail) {
        stop("operation failed")
      }
      "ok"
    },
    finally = {
      log$entries <- c(log$entries, "closed")
    }
  )
}

ok_log <- list2env(list(entries = character(0)))
run_with_cleanup(FALSE, ok_log)
print(ok_log$entries)

failed_log <- list2env(list(entries = character(0)))
tryCatch(run_with_cleanup(TRUE, failed_log), error = function(error) NULL)
print(failed_log$entries)
