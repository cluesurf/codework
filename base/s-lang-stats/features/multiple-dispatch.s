setClass("Asteroid")
setClass("Ship")
setGeneric("collide", function(a, b) standardGeneric("collide"))
setMethod("collide", c("Asteroid", "Asteroid"), function(a, b) "shatter")
setMethod("collide", c("Asteroid", "Ship"), function(a, b) "hull damage")
setMethod("collide", c("Ship", "Asteroid"), function(a, b) "evade")
setMethod("collide", c("Ship", "Ship"), function(a, b) "dock")

c(collide(new("Asteroid"), new("Ship")), collide(new("Ship"), new("Ship")))
