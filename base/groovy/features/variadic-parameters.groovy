int sumAll(int... values) {
    int total = 0
    for (int value : values) {
        total += value
    }
    return total
}

assert sumAll(1, 2, 3, 4) == 10
assert sumAll() == 0
println([sumAll(1, 2, 3, 4), sumAll()])
