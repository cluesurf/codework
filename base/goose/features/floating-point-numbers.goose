fn circleArea(radius: f64) -> f64 {
    return 3.141592653589793 * radius * radius;
}

fn main() {
    let area = circleArea(2.5);
    let inf = 1.0 / 0.0;
    let nan = 0.0 / 0.0;
    print(area, " ", inf, " ", nan != nan);
}
