let base: Int64 = 10

func addBase(x: Int64): Int64 {
    return x + base
}

func callWithShadow(): Int64 {
    let base: Int64 = 100
    let _ = base
    return addBase(5)
}

main() {
    println(callWithShadow())
}
