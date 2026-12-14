fn prime_bounds(): (usize, i32, i32) {
    const primes: [5]i32 = [2, 3, 5, 7, 11];
    return (primes.len(), primes[0], primes[primes.len() - 1]);
}

fn main(): i32 {
    const bounds = prime_bounds();
    return if bounds.0 == 5 && bounds.1 == 2 && bounds.2 == 11 { 0 } else { 1 };
}
