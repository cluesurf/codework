fn clamp(value: int, low: int, high: int) -> int {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    return value;
}

fn main() {
    print(clamp(15, 0, 10));
    print(clamp(-3, 0, 10));
    print(clamp(7, 0, 10));
}
