use prusti_contracts::*;

#[pure]
fn wrapping_add(left: u8, right: u8) -> u8 {
    left.wrapping_add(right)
}

#[pure]
fn wrapping_sub(left: u8, right: u8) -> u8 {
    left.wrapping_sub(right)
}

fn main() {
    assert_eq!(wrapping_add(250, 10), 4);
    assert_eq!(wrapping_sub(2, 5), 253);
}
