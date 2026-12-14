// Verify with: kani -Z function-contracts frame-conditions.rs
struct Point {
    x: i32,
    y: i32,
}

#[kani::modifies(point)]
#[kani::ensures(|_| point.x == value)]
fn set_x(point: &mut Point, value: i32) {
    point.x = value;
}

#[kani::proof_for_contract(set_x)]
fn verify_set_x_contract() {
    let mut point = Point { x: kani::any(), y: kani::any() };
    set_x(&mut point, kani::any());
}

#[kani::proof]
#[kani::stub_verified(set_x)]
fn verify_disjoint_frame() {
    let mut point = Point { x: kani::any(), y: kani::any() };
    let other_y = kani::any();
    let other = Point { x: 5, y: other_y };
    set_x(&mut point, 9);
    assert_eq!(point.x, 9);
    assert_eq!(other.x, 5);
    assert_eq!(other.y, other_y);
}
