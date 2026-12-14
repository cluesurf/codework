use std::thread;

fn parallel_read_sum(slice: &[i32]) -> [i32; 2] {
    thread::scope(|scope| {
        let first = scope.spawn(|| slice.iter().sum::<i32>());
        let second = scope.spawn(|| slice.iter().sum::<i32>());
        [first.join().unwrap(), second.join().unwrap()]
    })
}

fn main() {
    // Sharing `&mut value` across two spawned threads fails borrow checking statically.
    assert_eq!(parallel_read_sum(&[2, 4, 6]), [12, 12]);
}
