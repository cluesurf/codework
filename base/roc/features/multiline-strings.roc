module [address, lines]

address : Str
address =
    """
    Line 1
    Line 2
    """

lines : List Str
lines = Str.split_on(address, "\n")

expect List.len(lines) == 2
expect lines == ["Line 1", "Line 2"]
