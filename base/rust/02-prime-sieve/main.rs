use std::env;

fn main() {
    let limit: usize = env::args()
        .nth(1)
        .and_then(|s| s.parse().ok())
        .unwrap_or(1_000_000);

    if limit < 2 {
        println!("0 0 0");
        return;
    }

    let mut is_prime = vec![1u8; limit + 1];
    is_prime[0] = 0;
    is_prime[1] = 0;

    let mut p = 2usize;
    while p * p <= limit {
        if is_prime[p] != 0 {
            let mut m = p * p;
            while m <= limit {
                is_prime[m] = 0;
                m += p;
            }
        }
        p += 1;
    }

    let mut count: u64 = 0;
    let mut last_prime: u64 = 0;
    let mut sum: u64 = 0;

    for (n, &flag) in is_prime.iter().enumerate().skip(2) {
        if flag != 0 {
            let val = n as u64;
            count += 1;
            last_prime = val;
            sum += val;
        }
    }

    println!("{} {} {}", count, last_prime, sum);
}
