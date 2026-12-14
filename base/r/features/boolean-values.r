is_ready <- TRUE
has_error <- FALSE

can_proceed <- is_ready && !has_error
should_abort <- !is_ready || has_error
strict_logical <- is.logical(is_ready) && !is.logical(1L)

print(can_proceed)
print(should_abort)
print(FALSE || (3L > 5L))
print(typeof(is_ready) == "logical")
print(strict_logical)
