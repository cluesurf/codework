from std.collections import List


fn total_chars(words: List[String]) -> Int:
    var total = 0
    for word in words:
        total += len(word)
    return total


fn main():
    print(total_chars(["ant", "bear", "cat"]))
    print(total_chars(List[String]()))
