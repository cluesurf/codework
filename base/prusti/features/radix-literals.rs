use prusti_contracts::*;

#[pure]
#[ensures(result)]
fn all_equal_forty_two() -> bool {
    let binary = 0b101010;
    let octal = 0o52;
    let hexadecimal = 0x2A;
    binary == 42 && octal == 42 && hexadecimal == 42
}

fn main() {
    assert!(all_equal_forty_two());
}
