fun totalChars(words: Iterable<String>): Int {
    var total = 0
    for (word in words) {
        total += word.length
    }
    return total
}

fun main() {
    println(totalChars(listOf("ant", "bear", "cat")))
    println(totalChars(emptyList()))
}
