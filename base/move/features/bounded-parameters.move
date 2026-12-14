module demo::bounded_parameters {
    // Move bounds generic type parameters by abilities (`copy`, `drop`, `store`, `key`).
    public struct Token {
        id: u64,
    }

    public fun largest<T: copy + drop>(
        first: T,
        second: T,
        less_than: |&T, &T| bool has drop,
    ): T {
        if (less_than(&first, &second)) {
            second
        } else {
            first
        }
    }

    public fun consume_token(token: Token): u64 {
        let Token { id } = token;
        id
    }

    #[test]
    fun test_bounded_parameters() {
        assert!(largest(7u64, 12u64, |a, b| *a < *b) == 12, 0);
        assert!(largest(b"apple", b"pear", |a, b| a[0] < b[0]) == b"pear", 1);
        // `largest(Token { id: 1 }, Token { id: 2 }, cmp)` fails: Token lacks `copy + drop`.
        assert!(consume_token(Token { id: 1 }) == 1, 2);
    }
}
