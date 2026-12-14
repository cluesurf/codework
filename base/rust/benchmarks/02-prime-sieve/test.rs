mod code;

use std::env;

fn main() {
    let limit: usize = env::args()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(1_000_000);

    let (count, last_prime, sum) = code::sieve_primes(limit);
    println!("{} {} {}", count, last_prime, sum);
}
