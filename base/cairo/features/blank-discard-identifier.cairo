fn second_value<A, B, +Drop<A>>(pair: (A, B)) -> B {
    let (_, second) = pair;
    second
}

fn main() {
    assert_eq!(second_value((10_u32, 42_u32)), 42);
    assert_eq!(second_value(("skip", "keep")), "keep");
}
