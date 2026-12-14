fn circle_area(radius: f64) -> f64 {
    3.141592653589793 * radius * radius
}

#[kani::proof]
fn verify_floating_point_numbers() {
    let area = circle_area(2.5);
    assert!((area - 19.634954084936208).abs() < 1e-12);

    let infinity = 1.0_f64 / 0.0_f64;
    let not_a_number = 0.0_f64 / 0.0_f64;
    assert!(infinity.is_infinite() && infinity.is_sign_positive());
    assert!(not_a_number.is_nan());
    assert!(not_a_number != not_a_number);
}
