Describe(Value : int) : string =
    "int: {Value}"

Describe(Value : string) : string =
    "text: {Value}"

Describe(First : int, Second : int) : string =
    Sum := First + Second
    "pair: {Sum}"

RunOverloads() : tuple(string, string, string) =
    (Describe(42), Describe("hi"), Describe(3, 4))
