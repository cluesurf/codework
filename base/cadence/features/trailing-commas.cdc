access(all) fun joinTwo(
    _ first: String,
    _ second: String,
): String {
    return first.concat("-").concat(second)
}

access(all) fun main(): String {
    let colors: [String] = [
        "red",
        "green",
        "blue",
    ]
    assert(colors.length == 3, message: "expected three colors")
    return joinTwo(
        "red",
        "blue",
    )
}
