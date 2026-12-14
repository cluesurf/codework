base: int = 10

addBase = lambda x: int -> int {
    x + base
}

callWithLocalBase = lambda base: int -> int {
    addBase(5)
}

assert callWithLocalBase(100) == 15
