use std::thread;

fn threaded_sum(left: Vec<i32>, right: Vec<i32>) -> i32 {
    let first = thread::spawn(move || left.iter().sum::<i32>());
    let second = thread::spawn(move || right.iter().sum::<i32>());
    first.join().unwrap() + second.join().unwrap()
}

fn main() {
    assert_eq!(threaded_sum(vec![1, 2, 3], vec![4, 5, 6]), 21);
}
