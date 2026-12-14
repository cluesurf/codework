module demo::byte_strings {
    use std::vector;

    #[test]
    fun test_byte_string_magic() {
        let magic: vector<u8> = b"PNG\x0A";
        assert!(vector::length(&magic) == 4, 0);
        assert!(magic[0] == 80, 1);
        assert!(magic[1] == 78, 2);
        assert!(magic[2] == 71, 3);
        assert!(magic[3] == 10, 4);
        assert!(magic == x"504E470A", 5);
    }
}
