module demo::sum_types {
    // Fixed-point scale 100_000 (Move uses deterministic integer math with no floats).
    const SCALE: u64 = 100_000;
    const PI_MICROS: u64 = 3_141_593;

    public enum Shape has copy, drop {
        Circle { radius: u64 },
        Rectangle { width: u64, height: u64 },
    }

    public fun area_scaled(shape: Shape): u64 {
        match (shape) {
            Shape::Circle { radius } => (PI_MICROS * radius * radius) / 10,
            Shape::Rectangle { width, height } => width * height * SCALE,
        }
    }

    #[test]
    fun test_sum_types() {
        assert!(area_scaled(Shape::Circle { radius: 2 }) == 1_256_637, 0);
        assert!(area_scaled(Shape::Rectangle { width: 3, height: 4 }) == 1_200_000, 1);
    }
}
