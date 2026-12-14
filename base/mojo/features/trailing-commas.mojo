from std.collections import List


fn join_two(
    first: String,
    second: String,
) -> String:
    return first + "-" + second


fn main():
    var colors: List[String] = [
        "red",
        "green",
        "blue",
    ]
    print(len(colors))
    print(join_two(
        "red",
        "blue",
    ))
