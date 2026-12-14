fn main() {
    let mut count = 10;
    let ptr: *mut i32 = &mut count;
    unsafe {
        *ptr = 25;
    }
    println!("{count}");
}
