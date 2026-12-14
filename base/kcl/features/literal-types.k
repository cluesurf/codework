type Direction = "north" | "south" | "east" | "west"

step = lambda direction: Direction -> [int] {
    [0, 1] if direction == "north" else (
        [0, -1] if direction == "south" else (
            [1, 0] if direction == "east" else [-1, 0]
        )
    )
}

assert step("north") == [0, 1]
# step("up")  # compile error: "up" is not in "north" | "south" | "east" | "west"
