// Collect coverage and inspect hit counts per line and branch:
// `sui move test --coverage` then `sui move coverage source --module coverage_demo`
module demo::coverage_demo {
    public fun classify(n: i64): vector<u8> {
        if (n >= 0) {
            b"positive"
        } else {
            b"negative"
        }
    }

    #[test]
    fun covers_positive_branch_only() {
        assert!(classify(5) == b"positive", 0);
    }
}
