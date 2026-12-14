access(all) fun makeAdder(_ step: Int): fun (Int): Int {
    return fun (_ x: Int): Int {
        return x + step
    }
}

access(all) fun main(): [Int] {
    let addFive = makeAdder(5)
    return [addFive(7), makeAdder(10)(3)]
}
