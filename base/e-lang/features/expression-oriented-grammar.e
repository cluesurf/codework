def parity(n :int) :String {
    def label := if (n % 2 == 0) {
        "even"
    } else {
        "odd"
    }
    return label
}

println(parity(4))
println(parity(7))
