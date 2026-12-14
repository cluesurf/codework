func activeValue(): Int64 {
    /* Outer disabled block
    let candidate = /* inner disabled expression: 10 + 20 */ 0
    return candidate
    */
    return 42
}

main() {
    println(activeValue())
}
