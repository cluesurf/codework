func halvings(_ n: Int) -> Int {
    var current = n
    var count = 0
    while current > 1 {
        current /= 2
        count += 1
    }
    return count
}

print(halvings(16))
print(halvings(1))
