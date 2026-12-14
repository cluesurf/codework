access(all) let base: Int = 10

access(all) fun addBase(_ x: Int): Int {
    return x + base
}

access(all) fun callWithLocalBase(): Int {
    let base: Int = 100
    return addBase(5)
}

access(all) fun main(): Int {
    return callWithLocalBase()
}
