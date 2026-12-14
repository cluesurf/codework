module colors

pub def joinTwo(
    first: string,
    second: string,
) -> string {
    return first + "-" + second
}

test "trailing commas in lists and parameters" {
    let colors = [
        "red",
        "green",
        "blue",
    ]
    assert colors.length == 3
    assert joinTwo(colors[0], colors[2]) == "red-blue"
}
