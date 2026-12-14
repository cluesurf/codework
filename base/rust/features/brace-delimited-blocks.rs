fn clamp(value: i32, low: i32, high: i32) -> i32 {
    if value < low {
        return low;
    }
    if value > high {
        return high;
    }
    value
}

fn main() {
    println!("{} {} {}", clamp(15, 0, 10), clamp(-3, 0, 10), clamp(7, 0, 10));
}
