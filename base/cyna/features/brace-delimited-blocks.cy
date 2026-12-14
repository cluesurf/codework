fn clamp(value: i64, low: i64, high: i64): i64 {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    return value;
}

const low_clamped: i64 = clamp(-5, 0, 10);
const mid_value: i64 = clamp(6, 0, 10);
const high_clamped: i64 = clamp(42, 0, 10);
