#[kani::proof]
fn verify_character_literals() {
    let letter: char = 'A';
    let omega: char = 'Ω';

    assert_eq!(letter as u32, 65);
    assert_eq!(omega as u32, 937);
    assert_eq!(std::mem::size_of_val(&letter), 4);
}
