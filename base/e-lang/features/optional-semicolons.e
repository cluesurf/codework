def sumPair(a :int, b :int) :int {
    def left := a + 1
    def right := b + 1
    return left + right
}

println(sumPair(3, 4))
