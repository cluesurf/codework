func blockScopeDemo() -> (Int, Int) {
    let total = 10
    var innerTotal = 0
    do {
        let total = 25
        innerTotal = total
    }
    return (innerTotal, total)
}

print(blockScopeDemo())
