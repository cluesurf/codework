func hypotenuse(_ width: Double, _ height: Double) -> Double {
    func square(_ value: Double) -> Double {
        value * value
    }
    return (square(width) + square(height)).squareRoot()
}

print(hypotenuse(3.0, 4.0))
print(hypotenuse(5.0, 12.0))
