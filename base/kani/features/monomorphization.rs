use std::mem::size_of_val;
use std::ops::Add;

fn add_pair<T: Add<Output = T>>(left: T, right: T) -> T {
    left + right
}

#[kani::proof]
fn verify_monomorphization() {
    let integer_sum = add_pair::<i32>(4, 7);
    let float_sum = add_pair::<f64>(1.5, 3.0);

    assert_eq!(integer_sum, 11);
    assert_eq!(size_of_val(&integer_sum), 4);
    assert_eq!(float_sum, 4.5);
    assert_eq!(size_of_val(&float_sum), 8);
}
