List<Integer> repeatTimes(int count, Closure<Integer> action) {
    List<Integer> results = []
    for (int index = 0; index < count; index++) {
        results << action(index)
    }
    return results
}

assert repeatTimes(3) { int index -> index * 2 } == [0, 2, 4]
assert repeatTimes(0) { int index -> index } == []
println repeatTimes(3) { int index -> index * 2 }
