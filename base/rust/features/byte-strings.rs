fn main() {
    let magic: &[u8; 4] = b"PNG\x0A";
    println!("{:?} len={}", magic, magic.len());
}
