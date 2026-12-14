fn summarize(): i64 {
    const count = 42;
    const scores = [1.5, 2.5];
    return count + scores.len();
}

fn main(): i32 {
    return if summarize() == 44 { 0 } else { 1 };
}
