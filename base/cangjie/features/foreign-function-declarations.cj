foreign func abs(value: Int32): Int32

func cAbs(value: Int32): Int32 {
    return unsafe { abs(value) }
}

main() {
    println(cAbs(-42))
    println(cAbs(17))
}
