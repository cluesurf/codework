fun totalCharacters(words: List<String>): Int {
    var total = 0
    for (word in words) {
        total += word.length
    }
    return total
}

println(totalCharacters(listOf("ant", "bear", "cat")))
println(totalCharacters(emptyList()))
