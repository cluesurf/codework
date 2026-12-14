use std::thread;

// Standard library `thread::scope` joins every child task before the scope returns.
fn scoped_sum() -> i32 {
    thread::scope(|scope| {
        let first = scope.spawn(|| 2 * 21);
        let second = scope.spawn(|| 1 + 1);
        first.join().unwrap() + second.join().unwrap()
    })
}

fn main() {
    assert_eq!(scoped_sum(), 44);
}
