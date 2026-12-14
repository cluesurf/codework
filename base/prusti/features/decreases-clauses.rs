use prusti_contracts::*;

#[pure]
#[requires(m <= 3 && n <= 10)]
#[terminates((Int::new(m as i64), Int::new(n as i64)))]
fn ack(m: u64, n: u64) -> u64 {
    if m == 0 {
        n + 1
    } else if n == 0 {
        ack(m - 1, 1)
    } else {
        ack(m - 1, ack(m, n - 1))
    }
}

fn main() {
    assert_eq!(ack(2, 3), 9);
}
