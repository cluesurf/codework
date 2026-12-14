access(all) fun totalChars(_ words: [String]): Int {
    var total = 0
    for word in words {
        total += word.length
    }
    return total
}

access(all) fun main(): [Int] {
    return [
        totalChars(["ant", "bear", "cat"]),
        totalChars([])
    ]
}
