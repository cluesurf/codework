fn summarize() -> i64 {
    let count = 42;
    let scores = [1.5, 2.5];
    return count + scores.len;
}

fn main() {
    print(summarize()); // 44
}
