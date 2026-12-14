fn join_two(
    first: ByteArray,
    second: ByteArray,
) -> ByteArray {
    format!("{first}-{second}")
}

fn main() {
    let colors: Array<ByteArray> = array![
        "red",
        "green",
        "blue",
    ];
    assert_eq!(colors.len(), 3);
    assert_eq!(join_two("red", "blue",), "red-blue");
}
