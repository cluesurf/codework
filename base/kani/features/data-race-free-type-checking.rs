use std::thread;

fn parallel_read_sum(values: &[i32]) -> [i32; 2] {
    thread::scope(|scope| {
        let left = scope.spawn(|| values.iter().sum::<i32>());
        let right = scope.spawn(|| values.iter().sum::<i32>());
        [left.join().unwrap(), right.join().unwrap()]
    })
}

// Sharing an unsynchronized `&mut i32` across two spawned threads fails compilation (E0499).
fn main() {
    let totals = parallel_read_sum(&[2, 4, 6]);
    assert_eq!(totals, [12, 12]);
}
