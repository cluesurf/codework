func addOne(x: Int64): Int64 {
    return x + 1
}

func square(x: Int64): Int64 {
    return x * x
}

func applyAll(steps: Array<(Int64) -> Int64>, start: Int64): Int64 {
    var current = start
    for (step in steps) {
        current = step(current)
    }
    return current
}

main() {
    let operations: Array<(Int64) -> Int64> = [addOne, square]
    println(applyAll(operations, 3))
}
