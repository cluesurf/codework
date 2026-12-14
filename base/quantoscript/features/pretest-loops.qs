func halvings(n) {
    steps = 0
    while n > 1 {
        n = floor(n / 2)
        steps = steps + 1
    }
    return steps
}

print(halvings(1))
print(halvings(16))
