// Multimethods dispatch on the runtime types of every argument
class SpaceObject:
    name: string

class Asteroid : SpaceObject:
    mass: int

class Ship : SpaceObject:
    shields: int

def collide(a: SpaceObject, b: SpaceObject) -> string: return "bump"
def collide(a: Asteroid, b: Ship) -> string: return "asteroid hits ship"
def collide(a: Ship, b: Asteroid) -> string: return "ship evades asteroid"
def collide(a: Asteroid, b: Asteroid) -> string: return "asteroids shatter"

let entities: [SpaceObject] = [Asteroid { "ceres", 500 }, Ship { "nova", 100 }]
print(collide(entities[0], entities[1]))
print(collide(entities[1], entities[0]))
