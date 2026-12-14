func comparePair(_ x: Int, _ y: Int) -> String {
    switch (x, y) {
    case let (a, b) where a == b:
        return "equal"
    case let (a, b) where a > b:
        return "greater"
    default:
        return "less"
    }
}

print(comparePair(3, 3))
print(comparePair(5, 2))
print(comparePair(1, 4))
