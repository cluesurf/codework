interface SpaceObject {}
class Asteroid implements SpaceObject {}
class Ship implements SpaceObject {}

class CollisionResolver {
    def dispatch String collide(Ship a, Asteroid b) { "shield hit" }
    def dispatch String collide(Asteroid a, Ship b) { "shield hit" }
    def dispatch String collide(Asteroid a, Asteroid b) { "bounce" }
    def dispatch String collide(Ship a, Ship b) { "dock" }

    def static void main(String[] args) {
        val resolver = new CollisionResolver
        val SpaceObject ship = new Ship
        val SpaceObject rock = new Asteroid
        println(resolver.collide(ship, rock)) // shield hit
        println(resolver.collide(rock, rock)) // bounce
    }
}
