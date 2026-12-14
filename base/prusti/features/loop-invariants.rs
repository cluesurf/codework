use prusti_contracts::*;

#[requires(0 <= n && n <= 1_000_000)]
#[ensures(result == n * (n - 1) / 2)]
fn sum_up_to(n: i64) -> i64 {
    let mut i: i64 = 0;
    let mut total: i64 = 0;
    while i < n {
        body_invariant!(0 <= i && i <= n);
        body_invariant!(total == i * (i - 1) / 2);
        total += i;
        i += 1;
    }
    total
}

fn main() {
    assert_eq!(sum_up_to(5), 10);
    assert_eq!(sum_up_to(0), 0);
}
