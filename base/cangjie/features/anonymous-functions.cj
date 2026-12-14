func makeAdder(step: Int64): (Int64) -> Int64 {
    return { value: Int64 => value + step }
}

main() {
    let addFive = makeAdder(5)
    println(addFive(7))
    println(makeAdder(10)(3))
}
