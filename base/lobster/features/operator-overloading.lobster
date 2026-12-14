// Overload + on a 2D value struct for pairwise component addition
struct Vec2:
    x: int
    y: int

    def operator+(other: Vec2) -> Vec2:
        return Vec2 { x + other.x, y + other.y }

let sum = Vec2 { 1, 2 } + Vec2 { 3, 4 }
assert sum.x == 4 and sum.y == 6
print(sum)
