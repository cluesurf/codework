fn second_value<A, B>(pair: (A, B)) -> B {
    let (_, second) = pair;
    second
}

fn main() {
    assert_eq!(second_value(("skip", 42)), 42);
}
