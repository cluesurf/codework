fn main() {
    let score = 10;
    let ref_a = &score;
    let ref_b = &score;
    let total = *ref_a + *ref_b;
    // Mutating `score` while `ref_a` or `ref_b` is live fails borrow checking.
    println!("{total}");
}
