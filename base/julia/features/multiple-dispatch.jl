struct Asteroid end
struct Ship end

collide(::Ship, ::Asteroid) = "shield hit"
collide(::Asteroid, ::Ship) = "shield hit"
collide(::Asteroid, ::Asteroid) = "bounce"
collide(::Ship, ::Ship) = "dock"

println("Ship vs Asteroid -> ", collide(Ship(), Asteroid()))
println("Asteroid vs Asteroid -> ", collide(Asteroid(), Asteroid()))
