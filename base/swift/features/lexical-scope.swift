let base = 10

func addBase(_ x: Int) -> Int {
    x + base
}

func caller() -> Int {
    let base = 100
    _ = base
    return addBase(5)
}

print(caller())
