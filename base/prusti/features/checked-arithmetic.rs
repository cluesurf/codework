use prusti_contracts::*;

#[pure]
fn checked_add(left: u8, right: u8) -> Option<u8> {
    left.checked_add(right)
}

fn main() {
    assert_eq!(checked_add(200, 50), Some(250));
    assert_eq!(checked_add(250, 10), None);
}
