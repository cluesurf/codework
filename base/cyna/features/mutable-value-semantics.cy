fn swap_and_scale(left: &mut i32, right: &mut i32, factor: i32): void {
    const previous_left: i32 = *left;
    *left = (*right) * factor;
    *right = previous_left * factor;
}

fn main(): i32 {
    var a: i32 = 2;
    var b: i32 = 5;
    swap_and_scale(&mut a, &mut b, 3);
    // swap_and_scale(&mut a, &mut a, 3); // compile error: overlapping mutable borrow
    return if a == 15 && b == 6 { 0 } else { 1 };
}
