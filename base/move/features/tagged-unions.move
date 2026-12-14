module demo::tagged_unions {
    // Fixed-point scale 100_000 (Move omits floating-point types for determinism).
    const SCALE: u64 = 100_000;
    const PI_MICROS: u64 = 3_141_593;

    public enum Shape has copy, drop {
        Circle(u64),
        Rect(u64, u64),
    }

    public fun area_scaled(shape: Shape): u64 {
        match (shape) {
            Shape::Circle(radius) => (PI_MICROS * radius * radius) / 10,
            Shape::Rect(width, height) => width * height * SCALE,
        }
    }

    #[test]
    fun test_tagged_unions() {
        assert!(area_scaled(Shape::Circle(2)) == 1_256_637, 0);
        assert!(area_scaled(Shape::Rect(3, 4)) == 1_200_000, 1);
    }
}
