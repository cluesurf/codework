// Cairo uses fixed-point integer values (15, 25 represent 1.5, 2.5 in tenths).
fn summarize() -> u32 {
    let count = 42_u32;
    let scores = array![15_u32, 25];
    count + scores.len()
}

fn main() {
    assert_eq!(summarize(), 44);
}
