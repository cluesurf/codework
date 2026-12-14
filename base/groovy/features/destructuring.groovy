class Point {
    final int x
    final int y

    Point(int x, int y) {
        this.x = x
        this.y = y
    }

    int getAt(int index) {
        return index == 0 ? x : y
    }
}

def (x, y) = new Point(3, 4)
def (name, score) = ['Ada', 42]

assert x == 3 && y == 4
assert name == 'Ada' && score == 42
println([x, y, name, score])
