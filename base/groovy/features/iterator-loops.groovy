int totalChars(List<String> words) {
    int total = 0
    for (String word in words) {
        total += word.length()
    }
    return total
}

assert totalChars(['ant', 'bear', 'cat']) == 10
assert totalChars([]) == 0
println([totalChars(['ant', 'bear', 'cat']), totalChars([])])
