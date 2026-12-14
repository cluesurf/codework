access(all) fun blockScopeDemo(): [Int] {
    let total = 10
    var innerTotal = 0
    if true {
        let total = 25
        innerTotal = total
    }
    return [innerTotal, total]
}

access(all) fun main(): [Int] {
    return blockScopeDemo()
}
