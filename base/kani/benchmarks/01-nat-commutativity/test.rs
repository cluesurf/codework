mod code;

use code::*;

#[kani::proof]
fn verify_wrapping_identity_and_commutativity() {
    let a: u32 = kani::any();
    let b: u32 = kani::any();

    assert_eq!(add_wrapping(0, a), a);
    assert_eq!(add_wrapping(a, 0), a);
    assert_eq!(add_wrapping(a, b), add_wrapping(b, a));
}

#[kani::proof]
#[kani::unwind(18)]
fn verify_unary_bounded_commutativity() {
    let a: u8 = kani::any();
    let b: u8 = kani::any();
    kani::assume(a <= 16 && b <= 16);

    assert_eq!(add_unary_bounded(0, a), a as u16);
    assert_eq!(add_unary_bounded(a, 0), a as u16);
    assert_eq!(add_unary_bounded(a, b), add_unary_bounded(b, a));
}

fn main() {}
