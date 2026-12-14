#[kani::proof]
fn verify_byte_strings() {
    let magic: &[u8; 4] = b"PNG\x0A";
    assert_eq!(magic.len(), 4);
    assert_eq!(magic, &[80, 78, 71, 10]);

    let index: usize = kani::any();
    kani::assume(index < magic.len());
    assert!(magic[index] > 0);
}
