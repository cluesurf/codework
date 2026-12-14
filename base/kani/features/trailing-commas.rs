fn join_two(
    first: &str,
    second: &str,
) -> String {
    format!("{first}-{second}")
}

#[kani::proof]
fn verify_trailing_commas() {
    let colors = [
        "red",
        "green",
        "blue",
    ];
    assert_eq!(colors.len(), 3);
    assert_eq!(
        join_two(
            colors[0],
            colors[2],
        ),
        "red-blue"
    );
}
