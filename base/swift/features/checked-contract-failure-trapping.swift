func readElement(_ items: [Int], at index: Int) -> Int {
    precondition(items.indices.contains(index), "index out of bounds")
    return items[index]
}

let values = [10, 20, 30]
print(readElement(values, at: 1))
// readElement(values, at: 5) traps deterministically instead of causing UB.
