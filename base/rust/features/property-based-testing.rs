// Run 100 generated trials with automatic shrinking: cargo test
use proptest::prelude::*;

proptest! {
    #![proptest_config(ProptestConfig::with_cases(100))]
    #[test]
    fn reverse_involutive(xs in prop::collection::vec(any::<i32>(), 0..32)) {
        let mut rev = xs.clone();
        rev.reverse();
        rev.reverse();
        prop_assert_eq!(rev, xs);
    }
}
