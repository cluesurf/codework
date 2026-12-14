enum MathError: Error {
    case divisionByZero
}

func divide(_ a: Int, by b: Int) throws -> Int {
    guard b != 0 else { throw MathError.divisionByZero }
    return a / b
}

func safeDivide(_ a: Int, by b: Int) -> Int? {
    try? divide(a, by: b)
}

print(safeDivide(10, by: 2) as Any)
print(safeDivide(10, by: 0) as Any)
