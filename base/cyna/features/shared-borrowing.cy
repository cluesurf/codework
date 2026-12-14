fn sum_shared_borrows(): i32 {
    var score: i32 = 10;
    const ref_a: &i32 = &score;
    const ref_b: &i32 = &score;
    // score = 20; // compile error: score is borrowed by ref_a and ref_b
    return *ref_a + *ref_b;
}

fn main(): i32 {
    return if sum_shared_borrows() == 20 { 0 } else { 1 };
}
