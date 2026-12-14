# Compile with: nim c --multimethods:on multiple_dispatch.nim
type
  SpaceObject = ref object of RootObj
  Asteroid = ref object of SpaceObject
  Ship = ref object of SpaceObject

method collide(a, b: SpaceObject): string {.base.} = "miss"
method collide(a: Ship, b: Asteroid): string = "shield hit"
method collide(a: Asteroid, b: Ship): string = "shield hit"
method collide(a: Asteroid, b: Asteroid): string = "bounce"

let ship: SpaceObject = Ship()
let rock: SpaceObject = Asteroid()
echo collide(ship, rock)
echo collide(rock, rock)
