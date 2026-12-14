use prusti_contracts::*;

#[pure]
fn saturating_add(left: u8, right: u8) -> u8 {
    left.saturating_add(right)
}

#[pure]
fn saturating_sub(left: u8, right: u8) -> u8 {
    left.saturating_sub(right)
}

fn main() {
    assert_eq!(saturating_add(250, 20), 255);
    assert_eq!(saturating_sub(5, 12), 0);
}
