func applyTwice(fn: (Int64) -> Int64, value: Int64): Int64 {
    return fn(fn(value))
}

main() {
    println(applyTwice({ x => x + 3 }, 4))
    println(applyTwice({ x => x * 2 }, 3))
}
