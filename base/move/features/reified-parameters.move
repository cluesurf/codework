module demo::reified_parameters {
    use std::type_name;
    use std::vector;

    public enum Entry has copy, drop {
        Int(u64),
        Text(vector<u8>),
    }

    // Move preserves generic type arguments at runtime via `std::type_name::get<T>()`.
    public fun filter_by_type<T>(items: &vector<Entry>): vector<Entry> {
        let target = type_name::get<T>();
        let want_int = target == type_name::get<u64>();
        let want_text = target == type_name::get<vector<u8>>();
        let mut out = vector::empty<Entry>();
        let mut i = 0;
        let len = vector::length(items);
        while (i < len) {
            match (&items[i]) {
                Entry::Int(n) if (want_int) => vector::push_back(&mut out, Entry::Int(*n)),
                Entry::Text(s) if (want_text) => vector::push_back(&mut out, Entry::Text(*s)),
                _ => {},
            };
            i = i + 1;
        };
        out
    }

    #[test]
    fun test_reified_parameters() {
        let mixed = vector[Entry::Int(1), Entry::Text(b"red"), Entry::Int(2), Entry::Text(b"blue")];
        assert!(vector::length(&filter_by_type<vector<u8>>(&mixed)) == 2, 0);
        assert!(vector::length(&filter_by_type<u64>(&mixed)) == 2, 1);
    }
}
