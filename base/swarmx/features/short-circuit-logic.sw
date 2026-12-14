module logic

pub def safeDivides(divisor: int, dividend: int) -> bool {
    return divisor != 0 and (dividend % divisor == 0)
}

test "short-circuit skips right operand" {
    let mut probeCount = 0
    let probeSideEffect = || -> bool { probeCount += 1; return true }
    assert not safeDivides(0, 10)
    let res = true or probeSideEffect()
    assert res and probeCount == 0
}
