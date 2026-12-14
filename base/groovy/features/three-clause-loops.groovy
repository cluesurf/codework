int sumPowersBelow(int limit) {
    int total = 0
    for (int x = 1; x < limit; x *= 2) {
        total += x
    }
    return total
}

assert sumPowersBelow(100) == 127
assert sumPowersBelow(10) == 15
println([sumPowersBelow(100), sumPowersBelow(10)])
