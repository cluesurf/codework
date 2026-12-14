type NonZero is (int x) where x != 0

function divide(int n, NonZero d) -> (int r):
    return n / d

public export method test():
    NonZero divisor = 4
    assume divide(20, divisor) == 5
