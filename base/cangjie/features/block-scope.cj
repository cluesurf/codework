func blockScopeDemo(): (Int64, Int64) {
    let total = 10
    var innerTotal = 0
    if (true) {
        let total = 25
        innerTotal = total
    }
    return (innerTotal, total)
}

main() {
    let result = blockScopeDemo()
    println("(${result[0]}, ${result[1]})")
}
