access(all) fun applyTwice(_ transform: fun (Int): Int, _ value: Int): Int {
    return transform(transform(value))
}

access(all) fun main(): [Int] {
    let addThree = fun (_ x: Int): Int { return x + 3 }
    let doubleIt = fun (_ x: Int): Int { return x * 2 }
    return [
        applyTwice(addThree, 4),
        applyTwice(doubleIt, 3)
    ]
}
