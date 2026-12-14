use std::thread;

fn threaded_sum(first: Vec<i32>, second: Vec<i32>) -> i32 {
    let left = thread::spawn(move || first.iter().sum::<i32>());
    let right = thread::spawn(move || second.iter().sum::<i32>());
    left.join().unwrap() + right.join().unwrap()
}

fn main() {
    let total = threaded_sum(vec![1, 2, 3], vec![4, 5, 6]);
    assert_eq!(total, 21);
}
