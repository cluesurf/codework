fn circle_area(radius: f64) -> f64 {
    3.141592653589793 * radius * radius
}

fn main() {
    let area = circle_area(2.5);
    let infinity = 1.0_f64 / 0.0;
    let not_a_number = 0.0_f64 / 0.0;
    assert!((area - 19.634954084936208).abs() < 1e-12);
    assert!(infinity.is_infinite() && infinity.is_sign_positive());
    assert!(not_a_number.is_nan() && not_a_number != not_a_number);
    println!("area={area} inf={infinity} nan={not_a_number}");
}
