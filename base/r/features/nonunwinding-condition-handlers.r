low_disk_condition <- function(free_megabytes) {
  structure(
    list(
      message = sprintf("low disk: %d MB", free_megabytes),
      free_megabytes = free_megabytes
    ),
    class = c("low_disk_condition", "condition")
  )
}

check_disk <- function(free_megabytes) {
  if (free_megabytes < 20L) {
    signalCondition(low_disk_condition(free_megabytes))
  }
  sprintf("ok (%d MB)", free_megabytes)
}

events <- character(0)
status <- withCallingHandlers(
  check_disk(12L),
  low_disk_condition = function(condition) {
    events <<- c(events, sprintf("warn: %d", condition$free_megabytes))
  }
)

print(events)
print(status)
