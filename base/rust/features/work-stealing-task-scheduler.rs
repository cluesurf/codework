use rayon::prelude::*;

fn sum_squares_parallel(limit: u64) -> u64 {
    (1..=limit).into_par_iter().map(|i| i * i).sum()
}

fn main() {
    println!("{} {}", sum_squares_parallel(16), sum_squares_parallel(4));
}
