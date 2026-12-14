use prusti_contracts::*;

#[pure]
#[ensures(result == 42)]
fn active_value() -> i32 {
    /* Outer block comment wrapping a disabled candidate:
       /* Inner block comment: let legacy = 99; */
       Rust tracks block-comment nesting depth cleanly.
    */
    42
}

fn main() {
    assert_eq!(active_value(), 42);
}
