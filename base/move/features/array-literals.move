module demo::array_literals {
    use std::vector;

    public fun inspect_primes(): (u64, u64, u64) {
        let primes = vector[2u64, 3u64, 5u64, 7u64, 11u64];
        let len = vector::length(&primes);
        (len, primes[0], primes[len - 1])
    }

    #[test]
    fun test_array_literals() {
        let (len, first, last) = inspect_primes();
        assert!(len == 5 && first == 2 && last == 11, 0);
    }
}
