#[kani::proof]
fn verify_expression_blocks() {
    let area = {
        let width = 6;
        let height = 7;
        width * height
    };
    // Referencing `width` here fails compilation (not found in this scope).
    assert_eq!(area, 42);
}
