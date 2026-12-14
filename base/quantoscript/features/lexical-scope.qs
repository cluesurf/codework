base = 10

func addBase(x) {
    return x + base
}

func caller() {
    base := 100
    return addBase(5)
}

print(caller())
