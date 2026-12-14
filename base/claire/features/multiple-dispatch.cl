Body <: object()
Asteroid <: Body()
Ship <: Body()

[collide(a:Asteroid, b:Asteroid) : string -> "shatter"]
[collide(a:Asteroid, b:Ship) : string -> "hull breach"]
[collide(a:Ship, b:Asteroid) : string -> "evasive impact"]
[collide(a:Ship, b:Ship) : string -> "dock"]

[main() : string -> collide(Asteroid(), Ship())]
