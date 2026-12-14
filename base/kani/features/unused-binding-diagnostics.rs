// Under `#[deny(unused_variables)]`, leaving `let extra = width + height;`
// unread fails compilation until it is consumed or prefixed with `_`.
#[deny(unused_variables)]
fn compute_area(width: i32, height: i32) -> i32 {
    let _extra = width + height;
    width * height
}

#[kani::proof]
fn verify_compute_area() {
    assert_eq!(compute_area(4, 6), 24);
    let width: i32 = kani::any();
    let height: i32 = kani::any();
    kani::assume((0..=100).contains(&width) && (0..=100).contains(&height));
    assert!(compute_area(width, height) >= 0);
}
