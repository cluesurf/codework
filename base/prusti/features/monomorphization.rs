use std::mem::size_of;
use std::ops::Add;

fn add_pair<T: Add<Output = T>>(left: T, right: T) -> T {
    left + right
}

fn main() {
    assert_eq!(add_pair::<i32>(4, 7), 11);
    assert_eq!(size_of::<i32>(), 4);
    assert_eq!(add_pair::<f64>(1.5, 3.0), 4.5);
    assert_eq!(size_of::<f64>(), 8);
}
