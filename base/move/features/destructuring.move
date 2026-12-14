module demo::destructuring {
    public struct Point has copy, drop {
        x: u64,
        y: u64,
    }

    #[test]
    fun test_destructuring() {
        let point = Point { x: 3, y: 4 };
        let Point { x, y } = point;
        let (name, score) = (b"Ada", 42u64);

        assert!(x == 3 && y == 4, 0);
        assert!(name == b"Ada" && score == 42, 1);
    }
}
