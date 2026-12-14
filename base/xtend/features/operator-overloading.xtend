import org.eclipse.xtend.lib.annotations.Data

@Data
class Vec2 {
    int x
    int y

    def Vec2 operator_plus(Vec2 other) {
        new Vec2(x + other.x, y + other.y)
    }
}

class OperatorOverloading {
    def static void main(String[] args) {
        val sum = new Vec2(1, 2) + new Vec2(3, 4)
        println(sum) // Vec2 [x = 4, y = 6]
    }
}
