access(all) fun powerOfTwo(_ exponent: Int): Int {
    var result: Int = 1
    var step = 0
    while step < exponent {
        result *= 2
        step += 1
    }
    return result
}

access(all) fun factorial(_ n: Int): Int {
    var acc: Int = 1
    var k = 2
    while k <= n {
        acc *= k
        k += 1
    }
    return acc
}

access(all) fun main(): [Int] {
    return [powerOfTwo(100), factorial(30)]
}
