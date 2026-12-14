use std::thread;

fn threaded_sum(left: &[i32], right: &[i32]) -> i32 {
    let mut left_total = 0;
    let mut right_total = 0;
    thread::scope(|scope| {
        let first = scope.spawn(|| left_total = left.iter().sum());
        let second = scope.spawn(|| right_total = right.iter().sum());
        first.join().unwrap();
        second.join().unwrap();
    });
    left_total + right_total
}

fn main() {
    let total = threaded_sum(&[1, 2, 3], &[4, 5, 6]);
    assert_eq!(total, 21);
    println!("{total}");
}
