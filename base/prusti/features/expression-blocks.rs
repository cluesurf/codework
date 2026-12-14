fn main() {
    let area = {
        let width = 6;
        let height = 7;
        width * height
    };
    // Referencing `width` here is a compile-time unbound identifier error.
    assert_eq!(area, 42);
}
