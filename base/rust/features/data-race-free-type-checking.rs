use std::thread;

fn parallel_read_sum(nums: &[i32]) -> [i32; 2] {
    thread::scope(|scope| {
        let a = scope.spawn(|| nums.iter().sum::<i32>());
        let b = scope.spawn(|| nums.iter().sum::<i32>());
        // Sharing an unsynchronized `&mut i32` across both spawns fails borrow checking.
        [a.join().unwrap(), b.join().unwrap()]
    })
}

fn main() {
    println!("{:?}", parallel_read_sum(&[2, 4, 6]));
}
