module demo::speculative_rollback {
    const E_GUARD_FAILED: u64 = 1;

    public struct Counter has drop {
        total: u64,
    }

    // Move executes transactions atomically: any `abort` rolls back all prior writes.
    public fun run_speculative_update(counter: &mut Counter, guard_ok: bool): u64 {
        counter.total = counter.total + 5;
        assert!(guard_ok, E_GUARD_FAILED);
        counter.total
    }

    #[test]
    fun test_speculative_commit() {
        let mut counter = Counter { total: 10 };
        assert!(run_speculative_update(&mut counter, true) == 15, 0);
    }

    #[test]
    #[expected_failure(abort_code = E_GUARD_FAILED)]
    fun test_speculative_abort_rolls_back() {
        let mut counter = Counter { total: 10 };
        run_speculative_update(&mut counter, false);
    }
}
