fn main() {
    let magic: &[u8; 4] = b"PNG\x0A";
    assert_eq!(magic.len(), 4);
    assert_eq!(magic, &[80, 78, 71, 10]);
    println!("len={} bytes={:?}", magic.len(), magic);
}
