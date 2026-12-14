use vstd::prelude::*;

verus! {

pub open spec fn scaled_pi_millionths() -> int {
    3_141_593
}

} // verus!

pub fn circle_area(radius: f64) -> f64 {
    3.141592653589793 * radius * radius
}

fn main() {
    let area = circle_area(2.5);
    let inf = 1.0_f64 / 0.0_f64;
    let nan = 0.0_f64 / 0.0_f64;
    assert!((area - 19.634954084936208).abs() < 1e-12);
    assert!(inf.is_infinite() && inf.is_sign_positive());
    assert!(nan.is_nan() && nan != nan);
}
