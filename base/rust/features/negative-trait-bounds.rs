#![feature(negative_bounds)]

trait LocalOnly {}

struct ThreadLocalHandle;
impl LocalOnly for ThreadLocalHandle {}

fn send_across_thread<T: !LocalOnly>(value: T) -> T {
    value
}

fn main() {
    let sent = send_across_thread(99_i32);
    // send_across_thread(ThreadLocalHandle) fails to compile because LocalOnly is disallowed.
    println!("{sent}");
}
