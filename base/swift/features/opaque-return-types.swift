func makeCounter() -> some Sequence<Int> {
    1...3
}

let values = Array(makeCounter())
print(values)
// The concrete ClosedRange<Int> type stays hidden behind `some Sequence<Int>`.
