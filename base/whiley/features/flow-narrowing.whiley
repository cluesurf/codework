type string is int[]

function measure(string|int value) -> (int r):
    if value is string:
        return |value|
    else:
        return value

public export method test():
    assume measure("whiley") == 6
    assume measure(42) == 42
