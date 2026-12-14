module demo::null_safety {
    use std::option::{Self, Option};

    public fun find_city(code: vector<u8>): Option<vector<u8>> {
        if (code == b"BKY") {
            option::some(b"Berkeley")
        } else {
            option::none()
        }
    }

    public fun city_or_unknown(code: vector<u8>): vector<u8> {
        option::destroy_with_default(find_city(code), b"unknown")
    }

    #[test]
    fun test_null_safety() {
        assert!(city_or_unknown(b"BKY") == b"Berkeley", 0);
        assert!(city_or_unknown(b"ZZZ") == b"unknown", 1);
    }
}
