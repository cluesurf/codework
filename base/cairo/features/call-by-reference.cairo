fn swap_values(ref left: i32, ref right: i32) {
    let saved = left;
    left = right;
    right = saved;
}

fn main() {
    let mut alpha: i32 = 10;
    let mut beta: i32 = 25;
    swap_values(ref alpha, ref beta);
    assert_eq!(alpha, 25);
    assert_eq!(beta, 10);

    let mut negative: i32 = -1;
    let mut positive: i32 = 4;
    swap_values(ref negative, ref positive);
    assert_eq!(negative, 4);
    assert_eq!(positive, -1);
}
