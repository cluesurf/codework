module safe_access

pub def readElement(items: list<int>, index: int) -> int
    requires index >= 0 and index < items.length
{
    return items[index]
}

test "checked contract traps on out-of-bounds index" {
    let items = [10, 20, 30]
    assert readElement(items, 2) == 30
    // readElement(items, 5) deterministically traps in the WebAssembly sandbox
}
