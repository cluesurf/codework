$version: "2.0"

namespace example.lists

union IntList {
    empty: Unit
    cons: IntCons
}

structure IntCons {
    @required
    head: Integer
    @required
    tail: IntList
}

operation SumList {
    input := { @required list: IntList }
    output := { @required total: Integer }
}
