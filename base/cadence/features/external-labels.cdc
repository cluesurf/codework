access(all) fun copyRange(from startIndex: Int, to endIndex: Int): Int {
    return endIndex - startIndex
}

access(all) fun main(): [Int] {
    return [
        copyRange(from: 3, to: 10),
        copyRange(from: 0, to: 4)
    ]
}
