fn main() {
    let letter: char = 'A';
    let omega: char = 'Ω';
    assert_eq!(letter as u32, 65);
    assert_eq!(omega as u32, 937);
    println!("{} {}", letter as u32, omega as u32);
}
