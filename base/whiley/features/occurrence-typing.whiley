type string is int[]

function formatUnion(int|string value) -> (int r):
    if value is int:
        return value + 1
    else:
        return |value|

public export method test():
    assume formatUnion(9) == 10
    assume formatUnion("hello") == 5
