fn inspect_primes() -> (usize, i32, i32) {
    let primes = [2, 3, 5, 7, 11];
    (primes.len(), primes[0], primes[primes.len() - 1])
}

#[kani::proof]
fn verify_array_literals() {
    assert_eq!(inspect_primes(), (5, 2, 11));
}
