from std.collections import List


fn summarize() -> Int:
    var count = 42
    var scores = [1.5, 2.5]
    return count + len(scores)


fn main():
    print(summarize())
