import groovy.transform.EqualsAndHashCode
import groovy.transform.ToString

@EqualsAndHashCode
@ToString(includePackage = false)
class Vec2 {
    final int x
    final int y

    Vec2(int x, int y) {
        this.x = x
        this.y = y
    }

    Vec2 plus(Vec2 other) {
        return new Vec2(this.x + other.x, this.y + other.y)
    }
}

def sum = new Vec2(1, 2) + new Vec2(3, 4)
assert sum == new Vec2(4, 6)
println sum
