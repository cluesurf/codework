module absolute

pub def abs_val(x: int) -> int
    ensures result >= 0 and (result == x or result == -x)
{
    if x < 0 { return -x }
    return x
}

test "postcondition holds on both branches" {
    assert abs_val(-9) == 9
    assert abs_val(4) == 4
}
