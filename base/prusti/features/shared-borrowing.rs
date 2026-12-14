fn main() {
    let score = 10;
    let ref_a = &score;
    let ref_b = &score;
    // Assigning to `score` while `ref_a` or `ref_b` is live fails borrow checking (E0506).
    assert_eq!(*ref_a + *ref_b, 20);
}
