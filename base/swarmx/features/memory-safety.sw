module ownership

pub def sumSlice(slice: &list<int>) -> int {
    let mut total = 0
    for v in slice {
        total += v
    }
    return total
}

test "borrow ends before owned mutation without GC" {
    let mut values = [1, 2, 3]
    let firstSum = sumSlice(&values)
    values.push(4)
    assert firstSum == 6
    assert values.length == 4
}
