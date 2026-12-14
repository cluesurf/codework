module demo::call_by_reference {
    public fun swap_values(left: &mut i64, right: &mut i64) {
        let temp = *left;
        *left = *right;
        *right = temp;
    }

    #[test]
    fun test_swap_values() {
        let mut alpha: i64 = 10;
        let mut beta: i64 = 25;
        swap_values(&mut alpha, &mut beta);
        assert!(alpha == 25 && beta == 10, 0);

        let mut left: i64 = -1;
        let mut right: i64 = 4;
        swap_values(&mut left, &mut right);
        assert!(left == 4 && right == -1, 1);
    }
}
