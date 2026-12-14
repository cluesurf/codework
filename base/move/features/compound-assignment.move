module demo::compound_assignment {
    fun get_index(call_counter: &mut u64): u64 {
        *call_counter += 1;
        1
    }

    public fun bump_slot(counts: &mut vector<u64>, call_counter: &mut u64) {
        counts[get_index(call_counter)] += 5;
    }

    #[test]
    fun test_compound_assignment() {
        let mut counts = vector[10u64, 20u64];
        let mut calls: u64 = 0;
        bump_slot(&mut counts, &mut calls);
        assert!(counts == vector[10u64, 25u64], 0);
        assert!(calls == 1, 1);
    }
}
