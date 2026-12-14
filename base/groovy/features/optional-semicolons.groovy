int sumPair(int a, int b) {
    int left = a + 1
    int right = b + 1
    return left + right
}

assert sumPair(3, 4) == 9
assert sumPair(0, 0) == 2
println([sumPair(3, 4), sumPair(0, 0)])
