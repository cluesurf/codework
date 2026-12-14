import groovy.transform.Immutable

@Immutable(copyWith = true)
class Point {
    int x
    int y
}

def origin = new Point(3, 4)
def same = new Point(3, 4)
def moved = origin.copyWith(y: 9)

assert origin == same
assert origin.hashCode() == same.hashCode()
assert moved == new Point(3, 9)
println moved.toString()
