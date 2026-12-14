module ieee754

pub def circleArea(radius: f64) -> f64 {
    return 3.141592653589793 * radius * radius
}

test "binary floating-point and special IEEE-754 values" {
    let area = circleArea(2.5)
    let inf = 1.0 / 0.0
    let nan = 0.0 / 0.0
    assert area > 19.6349 and area < 19.6350
    assert inf.is_infinite()
    assert nan != nan
}
