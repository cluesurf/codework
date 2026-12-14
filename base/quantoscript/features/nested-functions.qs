func hypotenuse(width, height) {
    func square(value) {
        return value * value
    }
    return sqrt(square(width) + square(height))
}

print(hypotenuse(3, 4))
