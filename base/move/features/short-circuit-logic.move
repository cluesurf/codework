module demo::short_circuit_logic {
    public fun safe_divides(divisor: u64, dividend: u64): bool {
        divisor != 0 && (dividend % divisor == 0)
    }

    fun probe_side_effect(probe_count: &mut u64): bool {
        *probe_count = *probe_count + 1;
        true
    }

    #[test]
    fun test_short_circuit() {
        assert!(!safe_divides(0, 10), 0);
        assert!(safe_divides(5, 10), 1);

        let mut probe_count: u64 = 0;
        let outcome = true || probe_side_effect(&mut probe_count);
        assert!(outcome && probe_count == 0, 2);
    }
}
