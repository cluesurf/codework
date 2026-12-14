module demo::shared_borrowing {
    #[test]
    fun test_shared_borrowing() {
        let mut score: u64 = 10;
        let ref_a = &score;
        let ref_b = &score;
        // Mutating `score = 20;` while `ref_a` or `ref_b` is live fails borrow checking.
        let sum = *ref_a + *ref_b;
        assert!(sum == 20, 0);

        score = 20;
        assert!(score == 20, 1);
    }
}
