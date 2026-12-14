int countLongWords(List<String> words) {
    int count = 0
    int length = 0
    for (String word : words) {
        if ((length = word.length()) > 3) {
            count += length > 3 ? 1 : 0
        }
    }
    return count
}

assert countLongWords(['cat', 'apple', 'dog', 'banana']) == 2
assert countLongWords(['a', 'to', 'be']) == 0
println([countLongWords(['cat', 'apple', 'dog', 'banana']), countLongWords(['a', 'to', 'be'])])
