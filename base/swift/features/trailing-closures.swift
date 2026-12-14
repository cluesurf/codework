func repeatTimes(_ count: Int, action: (Int) -> Int) -> [Int] {
    var results: [Int] = []
    for index in 0..<count {
        results.append(action(index))
    }
    return results
}

let doubled = repeatTimes(3) { index in index * 2 }
let empty = repeatTimes(0) { index in index }
print(doubled, empty)
