final int base = 10

function addBase(int x) -> (int r)
ensures r == x + 10:
    return x + base

function caller() -> (int r):
    int base = 100
    return addBase(5)

public export method test():
    assume caller() == 15
