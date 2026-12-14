fn join_two(
    first: str<3>,
    second: str<4>,
) -> [u8; 8] {
    let left = first.as_bytes();
    let right = second.as_bytes();
    [left[0], left[1], left[2], 45, right[0], right[1], right[2], right[3]]
}

#[test]
fn test_trailing_commas() {
    let colors = [
        "red".as_bytes().as_slice(),
        "green".as_bytes().as_slice(),
        "blue".as_bytes().as_slice(),
    ];
    assert_eq(colors.len(), 3);
    assert_eq(join_two("red", "blue",), *b"red-blue");
}
