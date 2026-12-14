unsafe extern "C" {
    fn abs(value: i32) -> i32;
}

fn main() {
    let (a, b) = unsafe { (abs(-42), abs(17)) };
    println!("{a} {b}");
}
