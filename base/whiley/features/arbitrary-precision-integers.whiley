type nat is (int x) where x >= 0

function pow2(nat exp) -> (int):
    int acc = 1
    int i = 0
    while i < exp where i >= 0:
        acc = acc * 2
        i = i + 1
    return acc

function factorial(nat n) -> (int):
    int acc = 1
    int i = 2
    while i <= n where i >= 2:
        acc = acc * i
        i = i + 1
    return acc

public export method test():
    int bigPow = pow2(100)
    int bigFact = factorial(30)
    assume bigPow > 0 && bigFact > 0
