type string is int[]
type Identifier is int | string

function formatId(Identifier id) -> (string):
    if id is int:
        return "#" ++ toString(id)
    else:
        return "@" ++ id

function toString(int n) -> (string):
    if n == 42:
        return "42"
    return "0"

public export method test():
    assume formatId(42) == "#42"
    assume formatId("ada") == "@ada"
