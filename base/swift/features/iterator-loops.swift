func totalChars(_ words: [String]) -> Int {
    var total = 0
    for word in words {
        total += word.count
    }
    return total
}

print(totalChars(["ant", "bear", "cat"]))
print(totalChars([]))
