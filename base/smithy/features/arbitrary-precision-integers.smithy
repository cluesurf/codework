$version: "2.0"

namespace example.numbers

structure BigPowerResult {
    @required
    twoTo100: BigInteger
    @required
    factorial30: BigInteger
}

@examples([
    {
        title: "Exact arbitrary-precision integers"
        output: {
            twoTo100: 1267650600228229401496703205376
            factorial30: 265252859812191058636308480000000
        }
    }
])
operation ComputeBigInts {
    output: BigPowerResult
}
