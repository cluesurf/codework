module demo::checked_arithmetic {
    use std::option::{Self, Option};

    // Move arithmetic is always checked and aborts automatically on overflow.
    public fun checked_add_u8(a: u8, b: u8): u8 {
        a + b
    }

    public fun try_add_u8(a: u8, b: u8): Option<u8> {
        if (255u8 - a < b) {
            option::none()
        } else {
            option::some(a + b)
        }
    }

    #[test]
    fun test_checked_add() {
        assert!(checked_add_u8(200, 50) == 250, 0);
        assert!(try_add_u8(200, 50) == option::some(250), 1);
        assert!(option::is_none(&try_add_u8(250, 10)), 2);
    }

    #[test]
    #[expected_failure(arithmetic_error, location = Self)]
    fun test_overflow_aborts() {
        checked_add_u8(250, 10);
    }
}
