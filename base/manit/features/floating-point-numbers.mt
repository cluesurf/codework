fn circle_area(radius: f64) -> f64 {
    return 3.141592653589793 * radius * radius;
}

fn inspect_ieee() -> (f64, f64, bool) {
    let area = circle_area(2.5);
    let inf = 1.0 / 0.0;
    let nan = 0.0 / 0.0;
    return (area, inf, nan != nan);
}
