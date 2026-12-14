module bounds

pub def clamp(value: int, low: int, high: int) -> int {
    if value < low {
        return low
    }
    if value > high {
        return high
    }
    return value
}

test "clamp respects brace-delimited branches" {
    assert clamp(-3, 0, 10) == 0
    assert clamp(14, 0, 10) == 10
    assert clamp(5, 0, 10) == 5
}
