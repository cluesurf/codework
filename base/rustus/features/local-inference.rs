fn summarize() -> usize {
    let count = 42;
    let scores = [1.5, 2.5];
    count + scores.len()
}

fn main() {
    assert_eq!(summarize(), 44);
}
