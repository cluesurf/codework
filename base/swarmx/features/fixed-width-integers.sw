module widths

test "fixed-width integer sizes across platforms" {
    let small: i8 = 127
    let port: u16 = 65535
    let counter: i64 = 1000000000000
    assert size_of(small) == 1
    assert size_of(port) == 2
    assert size_of(counter) == 8
}
