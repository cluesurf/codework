func trimSpaces(text: String): String {
    return text.trimAscii()
}

func splitWords(text: String): Array<String> {
    return text.split(" ", removeEmpty: true)
}

func capitalizeWords(words: Array<String>): String {
    let titled = Array<String>(words.size, { i => words[i].toAsciiTitle() })
    return String.join(titled, delimiter: " ")
}

func normalizeName(raw: String): String {
    return raw |> trimSpaces |> splitWords |> capitalizeWords
}

main() {
    println(" ada lovelace " |> normalizeName)
}
