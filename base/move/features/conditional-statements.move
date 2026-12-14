module demo::conditional_statements {
    use std::vector;

    public fun record_sign(n: i64, log: &mut vector<vector<u8>>) {
        if (n > 0) {
            vector::push_back(log, b"pos");
        } else if (n == 0) {
            vector::push_back(log, b"zero");
        } else {
            vector::push_back(log, b"neg");
        };
    }

    #[test]
    fun test_conditional_statements() {
        let mut log = vector::empty<vector<u8>>();
        record_sign(4, &mut log);
        record_sign(0, &mut log);
        record_sign(-9, &mut log);
        assert!(log == vector[b"pos", b"zero", b"neg"], 0);
    }
}
