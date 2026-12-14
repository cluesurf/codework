module demo::gas_and_fuel_metering {
    // The Move VM deducts deterministic instruction gas on every loop step.
    // Run with a 500-unit gas limit (`sui move test --gas-limit 500`):
    // `test_within_budget` passes while `spin(100_000)` halts with OUT_OF_GAS.
    public fun spin(n: u64): u64 {
        let mut count: u64 = 0;
        while (count < n) {
            count = count + 1;
        };
        count
    }

    #[test]
    fun test_within_budget() {
        assert!(spin(5) == 5, 0);
    }

    #[test]
    #[expected_failure(out_of_gas)]
    fun test_exceeds_budget() {
        let _ = spin(100_000);
    }
}
