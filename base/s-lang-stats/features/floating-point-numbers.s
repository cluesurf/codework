circleArea <- function(radius) 3.141592653589793 * radius * radius

area <- circleArea(2.5)
posInf <- 1.0 / 0.0
notNum <- 0.0 / 0.0
list(area = area, posInf = posInf, isNaN = is.nan(notNum))
