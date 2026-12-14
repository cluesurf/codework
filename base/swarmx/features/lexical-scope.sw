module scope

let base = 10

pub def addBase(x: int) -> int {
    return x + base
}

pub def caller() -> int {
    let base = 100
    return addBase(5)
}

test "lexical scope resolves surrounding definition" {
    assert caller() == 15
}
