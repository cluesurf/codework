import org.eclipse.xtend.lib.annotations.Data

@Data
class Point {
    int x
    int y

    def Point withY(int newY) {
        new Point(x, newY)
    }
}

class DataClassesDemo {
    def static void main(String[] args) {
        val first = new Point(3, 4)
        val second = new Point(3, 4)
        val moved = first.withY(9)
        println(first == second) // true
        println(moved)           // Point [x = 3, y = 9]
    }
}
