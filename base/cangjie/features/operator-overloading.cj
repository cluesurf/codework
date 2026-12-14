struct Vec2 {
    public Vec2(public let x: Int64, public let y: Int64) {}

    public operator func +(other: Vec2): Vec2 {
        return Vec2(this.x + other.x, this.y + other.y)
    }
}

main() {
    let sum = Vec2(1, 2) + Vec2(3, 4)
    println("Vec2(${sum.x}, ${sum.y})")
}
