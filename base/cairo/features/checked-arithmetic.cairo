use core::num::traits::CheckedAdd;

fn checked_add_u8(left: u8, right: u8) -> Option<u8> {
    left.checked_add(right)
}

fn main() {
    assert_eq!(checked_add_u8(200_u8, 50_u8), Option::Some(250_u8));
    assert_eq!(checked_add_u8(250_u8, 10_u8), Option::None);
}
