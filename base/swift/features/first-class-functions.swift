func addOne(_ x: Int) -> Int { x + 1 }
func square(_ x: Int) -> Int { x * x }

func applyAll(_ operations: [(Int) -> Int], to value: Int) -> Int {
    operations.reduce(value) { current, operation in
        operation(current)
    }
}

print(applyAll([addOne, square], to: 3))
