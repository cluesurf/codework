module demo::hygienic_macros {
    // Move 2024 `macro fun` is hygienic: inner `temp` never shadows the caller's `temp`.
    public macro fun swap<$T>($a: &mut $T, $b: &mut $T) {
        let temp = *$a;
        *$a = *$b;
        *$b = temp;
    }

    #[test]
    fun test_hygienic_swap() {
        let mut temp: u64 = 10;
        let mut other: u64 = 25;
        swap!(&mut temp, &mut other);
        assert!(temp == 25 && other == 10, 0);
    }
}
