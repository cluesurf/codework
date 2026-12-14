func divides(a: Int64, b: Int64): Bool {
    return b % a == 0
}

struct Divisor {
    public Divisor(public let value: Int64) {}

    public operator func |(target: Int64): Bool {
        return divides(this.value, target)
    }
}

main() {
    println(Divisor(3) | 12)
    println(Divisor(5) | 12)
}
