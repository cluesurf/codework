fn ends_sum(xs: &[i32]) -> i32 {
    match xs {
        [first, .., last] => first + last,
        [only] => *only,
        [] => 0,
    }
}

fn main() {
    println!("{} {} {}", ends_sum(&[10, 20, 30, 5]), ends_sum(&[9]), ends_sum(&[]));
}
