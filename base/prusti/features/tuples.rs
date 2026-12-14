fn main() {
    let pioneer: (&str, i32) = ("Ada", 1843);
    let first = pioneer.0;
    let second = pioneer.1;
    assert_eq!(first, "Ada");
    assert_eq!(second, 1843);
}
