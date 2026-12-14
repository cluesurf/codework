let word = "ca\u{0301}fe\u{0301}"
let secondIndex = word.index(after: word.startIndex)
let secondGrapheme = word[secondIndex]
print(word.count)
print(secondGrapheme)
