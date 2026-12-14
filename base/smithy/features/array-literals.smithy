$version: "2.0"

namespace example.collections

list IntList {
    member: Integer
}

metadata primes = [2, 3, 5, 7, 11]

structure PrimeSummary {
    @required
    count: Integer = 5
    @required
    first: Integer = 2
    @required
    last: Integer = 11
}
