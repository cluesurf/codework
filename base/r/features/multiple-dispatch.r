library(methods)

setClass("Asteroid", slots = list(mass = "numeric"))
setClass("Ship", slots = list(name = "character"))

setGeneric("collide", function(a, b) standardGeneric("collide"))
setMethod("collide", c("Ship", "Asteroid"), function(a, b) "shield hit")
setMethod("collide", c("Asteroid", "Ship"), function(a, b) "shield hit")
setMethod("collide", c("Asteroid", "Asteroid"), function(a, b) "bounce")

ship <- new("Ship", name = "Vega")
rock <- new("Asteroid", mass = 42)
print(collide(ship, rock))
print(collide(rock, rock))
