func totalChars(words: Array<String>): Int64 {
    var total = 0
    for (word in words) {
        total += word.size
    }
    return total
}

main() {
    let words = ["ant", "bear", "cat"]
    println(totalChars(words))
    println(totalChars([]))
}
