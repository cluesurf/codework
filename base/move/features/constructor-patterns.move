module demo::constructor_patterns {
    const SCALE: u64 = 1_000;
    const PI_MILLIS: u64 = 3_141_593;

    public enum Shape has copy, drop {
        Circle(u64),
        Rect(u64, u64),
    }

    public fun area_millis(shape: Shape): u64 {
        match (shape) {
            Shape::Circle(r) => (PI_MILLIS * r * r) / 1_000,
            Shape::Rect(w, h) => w * h * SCALE,
        }
    }

    #[test]
    fun test_constructor_patterns() {
        assert!(area_millis(Shape::Rect(3, 4)) == 12_000, 0);
        assert!(area_millis(Shape::Circle(2)) == 12_566, 1);
    }
}
