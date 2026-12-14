module demo::variable_assignment {
    public fun update_score(): u64 {
        let mut score: u64 = 10;
        score = score + 15;
        assert!(score == 25, 0);
        score = 40;
        score
    }

    #[test]
    fun test_variable_assignment() {
        assert!(update_score() == 40, 0);
    }
}
