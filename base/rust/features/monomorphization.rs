use std::mem::size_of;
use std::ops::Add;

fn add_pair<T: Add<Output = T>>(left: T, right: T) -> T {
    left + right
}

fn main() {
    let int_sum = add_pair::<i32>(4, 7);
    let float_sum = add_pair::<f64>(1.5, 3.0);
    println!("{int_sum} ({}B) {float_sum} ({}B)", size_of::<i32>(), size_of::<f64>());
}
