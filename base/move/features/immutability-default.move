module demo::immutability_default {
    // Move 2024 makes `let` bindings immutable by default unless marked `mut`.
    public fun immutability_demo(): (u64, u64, u64) {
        let base: u64 = 10;
        let next = base + 5;
        // Reassigning `base = 20;` fails at compile time without `mut`.

        let mut count: u64 = 0;
        count = count + 1;
        count = count + 1;
        (base, next, count)
    }

    #[test]
    fun test_immutability_default() {
        let (base, next, count) = immutability_demo();
        assert!(base == 10 && next == 15 && count == 2, 0);
    }
}
