// Pure functions in Whiley cannot allocate references or invoke impure methods
function squareSum(int a, int b) -> (int r)
ensures r == a * a + b * b:
    return a * a + b * b

public export method test():
    assume squareSum(3, 4) == 25
