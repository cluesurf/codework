fn middle<A, B, C>(triple: (A, B, C)) -> B {
    let (_, second, _) = triple;
    second
}

fn main() {
    assert_eq!(middle((1, 42, 9)), 42);
    assert_eq!(middle(("a", "b", "c")), "b");
}
