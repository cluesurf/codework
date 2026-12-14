computeCount <- 0
computeScore <- function() {
  computeCount <<- computeCount + 1
  21
}

addSelf <- function(lazyValue) lazyValue + lazyValue
ignoreFirst <- function(lazyValue, fallback) fallback

ignored <- ignoreFirst(computeScore(), 0)
countAfterIgnore <- computeCount
doubled <- addSelf(computeScore())
c(ignored, countAfterIgnore, doubled, computeCount)
