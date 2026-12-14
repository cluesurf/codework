module bindings

test "bindings are immutable unless marked mut" {
    let base = 10
    let next = base + 5
    let mut counter = 0
    counter += 2
    assert next == 15
    assert counter == 2
}
