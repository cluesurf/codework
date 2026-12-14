isReady <- TRUE
hasError <- FALSE

c(isReady && !hasError, !isReady || hasError, is.logical(1))
