func countTypes<each T>(_ values: repeat each T) -> Int {
    var count = 0
    for _ in repeat each values {
        count += 1
    }
    return count
}

print(countTypes(1, "a", true))
print(countTypes())
