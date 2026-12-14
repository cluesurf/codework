access(all) fun main(): [Int] {
    let base = 10
    let next = base + 5

    // `let` bindings reject reassignment; `var` explicitly opts into mutation.
    var count = 0
    count = count + 1
    count = count + 1
    return [base, next, count]
}
