scale <- 2

scaled <- function(value) {
  active_scale <- get("scale", envir = parent.frame())
  value * active_scale
}

withScaleTen <- function(value) {
  scale <- 10
  scaled(value)
}

c(scaled(4), withScaleTen(4))
