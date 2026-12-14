use prusti_contracts::*;

#[pure]
#[ensures(result)]
fn matches_one_million() -> bool {
    let readable: i32 = 1_000_000;
    readable == 1000000
}

fn main() {
    assert!(matches_one_million());
}
