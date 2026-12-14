fn joinTwo(
    first: u8[:],
    second: u8[:],
) -> u8[>..] {
    return first + "-" + second;
}

fn main() {
    let colors = [
        "red",
        "green",
        "blue",
    ];
    print(joinTwo(colors[0], colors[2])); // red-blue
}
