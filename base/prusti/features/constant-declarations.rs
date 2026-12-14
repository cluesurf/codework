use prusti_contracts::*;

const MAX_RETRIES: i32 = 3;

#[pure]
#[requires(0 <= extra && extra <= 1_000_000)]
#[ensures(result == MAX_RETRIES + extra)]
fn total_attempts(extra: i32) -> i32 {
    MAX_RETRIES + extra
}

fn main() {
    assert_eq!(total_attempts(2), 5);
}
