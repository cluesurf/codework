fn main() {
    let pair: (ByteArray, u32) = ("Ada", 1843);
    let (first, second) = pair;

    assert_eq!(first, "Ada");
    assert_eq!(second, 1843);
}
