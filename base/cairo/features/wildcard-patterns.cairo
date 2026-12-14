fn middle<A, B, C, +Drop<A>, +Drop<C>>(triple: (A, B, C)) -> B {
    let (_, second, _) = triple;
    second
}

fn main() {
    assert_eq!(middle((1_u32, 42_u32, 9_u32)), 42);
    assert_eq!(middle(("a", "b", "c")), "b");
}
