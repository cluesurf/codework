fn join_two(
    first: string,
    second: string,
) -> string {
    return first + "-" + second;
}

fn main() {
    let colors = [
        "red",
        "green",
        "blue",
    ];
    print(colors.len());
    print(join_two(
        "red",
        "blue",
    ));
}
