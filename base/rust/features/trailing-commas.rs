fn join_two(
    first: &str,
    second: &str,
) -> String {
    format!("{first}-{second}")
}

fn main() {
    let colors = [
        "red",
        "green",
        "blue",
    ];
    println!("{} {}", colors.len(), join_two("red", "blue",));
}
