int sumPositive(List<Integer> items) {
    int total = 0
    for (int item : items) {
        if (item < 0) {
            continue
        }
        total += item
    }
    return total
}

assert sumPositive([3, -1, 4, -2, 5]) == 12
assert sumPositive([-5, -1]) == 0
println([sumPositive([3, -1, 4, -2, 5]), sumPositive([-5, -1])])
