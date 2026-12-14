fn sum_snapshots(first: @u32, second: @u32) -> u32 {
    *first + *second
}

fn main() {
    let score: u32 = 10;
    let ref_a: @u32 = @score;
    let ref_b: @u32 = @score;

    // Unlimited read-only snapshots coexist while `score` stays immutable.
    assert_eq!(sum_snapshots(ref_a, ref_b), 20);
}
