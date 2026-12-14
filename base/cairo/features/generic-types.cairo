fn first_or_default<T, +Clone<T>, +Drop<T>>(items: Span<T>, fallback: T) -> T {
    if items.len() == 0 {
        fallback
    } else {
        items.at(0).clone()
    }
}

fn main() {
    let numbers = array![10_u32, 20];
    let empty: Array<ByteArray> = array![];

    assert_eq!(first_or_default(numbers.span(), 0_u32), 10);
    assert_eq!(first_or_default(empty.span(), "none"), "none");
}
