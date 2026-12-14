module division

pub def safe_div(a: int, b: int) -> int
    requires b != 0
{
    return a / b
}

pub def guarded(a: int, b: int) -> int {
    if b != 0 {
        return safe_div(a, b)
    }
    return 0
}

test "precondition enforces nonzero divisor" {
    assert guarded(12, 3) == 4
    assert guarded(12, 0) == 0
}
