fn inspect_primes() -> (u32, u32, u32) {
    let primes: [u32; 5] = [2, 3, 5, 7, 11];
    (primes.len(), primes[0], primes[primes.len() - 1])
}

#[test]
fn test_array_literals() {
    assert_eq(inspect_primes(), (5, 2, 11));
}
