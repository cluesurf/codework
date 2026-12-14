# pragma version ^0.4.0

@external
@pure
def join_two(
    first: String[16],
    second: String[16],
) -> String[33]:
    colors: String[8][3] = [
        "red",
        "green",
        "blue",
    ]
    assert len(colors) == 3
    return concat(first, " ", second)
