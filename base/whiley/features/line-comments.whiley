// Double an integer input using a pure verified function
function doubleValue(int n) -> (int r)
ensures r == 2 * n:
    return 2 * n // multiply input by 2

public export method test():
    assume doubleValue(6) == 12
