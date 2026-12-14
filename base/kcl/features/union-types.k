formatId = lambda identifier: int | str -> str {
    "#${identifier}" if typeof(identifier) == "int" else "@${identifier}"
}

assert formatId(42) == "#42"
assert formatId("ada") == "@ada"
