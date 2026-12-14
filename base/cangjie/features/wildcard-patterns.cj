func middle<A, B, C>(triple: (A, B, C)): B {
    match (triple) {
        case (_, y, _) => y
    }
}

main() {
    println(middle((1, 42, 9)))
    println(middle(("a", "b", "c")))
}
