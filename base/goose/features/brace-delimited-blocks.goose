fn clamp(value: i32, low: i32, high: i32) -> i32 {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    return value;
}

fn main() {
    print(clamp(-5, 0, 10), " ", clamp(7, 0, 10), " ", clamp(25, 0, 10));
}
