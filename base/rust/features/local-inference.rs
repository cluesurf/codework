fn summarize() -> usize {
    let count = 42;
    let scores = vec![1.5, 2.5];
    count + scores.len()
}

fn main() {
    println!("{}", summarize());
}
