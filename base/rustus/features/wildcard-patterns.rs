fn middle<T>(triple: (T, T, T)) -> T {
    let (_, y, _) = triple;
    y
}

fn main() {
    assert_eq!(middle((10, 20, 30)), 20);
    assert_eq!(middle(("a", "b", "c")), "b");
}
