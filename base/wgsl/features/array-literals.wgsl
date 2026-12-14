fn primeSummary() -> vec3<i32> {
    let primes = array<i32, 5>(2, 3, 5, 7, 11);
    return vec3<i32>(5, primes[0], primes[4]);
}
