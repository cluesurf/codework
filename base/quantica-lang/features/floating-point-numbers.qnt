fn circle_area(radius: float) -> float {
    return 3.141592653589793 * radius * radius;
}

fn main() {
    let area: float = circle_area(2.5);
    let positive_inf: float = 1.0 / 0.0;
    let not_a_number: float = 0.0 / 0.0;
    let nan_is_unequal: bool = not_a_number != not_a_number;
    print(area);
    print(positive_inf);
    print(nan_is_unequal);
}
