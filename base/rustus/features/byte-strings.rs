fn main() {
    let magic: &[u8; 4] = b"PNG\x0A";
    assert_eq!(magic.len(), 4);
    assert_eq!(magic[0], b'P');
    assert_eq!(magic[1], b'N');
    assert_eq!(magic[2], b'G');
    assert_eq!(magic[3], 0x0A);
}
