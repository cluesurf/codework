func secondValue<A, B>(pair: (A, B)): B {
    let (_, second) = pair
    return second
}

main() {
    println(secondValue((10, 42)))
    println(secondValue(("skip", "keep")))
}
