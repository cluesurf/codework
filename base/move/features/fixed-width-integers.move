module demo::fixed_width_integers {
    use std::bcs;
    use std::vector;

    #[test]
    fun test_fixed_width_integers() {
        let small: i8 = 127;
        let port: u16 = 65535;
        let counter: i64 = 1_000_000_000_000;

        assert!(vector::length(&bcs::to_bytes(&small)) == 1, 0);
        assert!(vector::length(&bcs::to_bytes(&port)) == 2, 1);
        assert!(vector::length(&bcs::to_bytes(&counter)) == 8, 2);
    }
}
