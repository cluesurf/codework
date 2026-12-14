Colors : []string = array{
    "red",
    "green",
    "blue",
}

JoinTwo(
    First : string,
    Second : string,
) : string =
    "{First}-{Second}"

RunTrailingCommas() : tuple(int, string) =
    Joined := JoinTwo(
        "red",
        "blue",
    )
    (Colors.Length, Joined)
