struct Vec2 {
    let x: Int
    let y: Int

    static func + (lhs: Vec2, rhs: Vec2) -> Vec2 {
        Vec2(x: lhs.x + rhs.x, y: lhs.y + rhs.y)
    }
}

let sum = Vec2(x: 1, y: 2) + Vec2(x: 3, y: 4)
print(sum)
